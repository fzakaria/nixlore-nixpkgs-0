From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dcgm: 4.3.1 -> 4.6.1; prometheus-dcgm-exporter: 4.3.1-4.4.0 -> 4.8.4; nixos/prometheus-exporters: add dcgm
Date: Mon, 28 Sep 2026 04:39:01 +0000
Message-ID: <567739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567739
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Bump the NVIDIA data-center GPU metrics stack to the current upstream releases, and add a first-class NixOS module for the exporter. The two packages are version-coupled (both `package.nix` files carry an `N.B.` comment saying to bump them together):

| package | old | new |
|---|---|---|
| `dcgm` | 4.3.1 (untagged rev) | **4.6.1** (tagged) |
| `prometheus-dcgm-exporter` | 4.3.1-4.4.0 | **4.8.4** |

`prometheus-dcgm-exporter` 4.8.4 vendors `NVIDIA/go-dcgm v1.4611.2` (encoding DCGM 4.6.1) and links `-ldcgm` at build time, so it must build against `dcgm` 4.6.1. Upstream also dropped the old `<dcgm>-<exporter>` exporter tag scheme in favour of a bare version.

## Changes

**`dcgm: 4.3.1 -> 4.6.1`**
- Switch to the tagged `v4.6.1` release and build against `cudaPackages_13` (CUDA 13).
- CUDA 13 split the CRT headers (`crt/host_defines.h`) out of `cuda_nvcc` into a standalone `cuda_crt` package — added to the redist set feeding the combined-headers dir (build-time only; excluded from the runtime closure via `disallowedReferences`).
- Regenerate all patches against the substantially-refactored 4.6.1 tree, and document each patch's upstream status:
  - `remove-non-cuda13.patch` (was `remove-cuda-11.patch`): upstream now builds plugins/proftesters for CUDA 11/12/13; strip the 11 and 12 targets, restrict `FindCuda`/`SUPPORTED_CUDA_VERSIONS` to 13, and re-point the test targets that hardcode `${CUDA12_INCLUDE_DIR}` at `${CUDA13_INCLUDE_DIR}`. (Nix-specific: nixpkgs wires up one CUDA major.)
  - `drop-lfs-prebuilt-binaries.patch`: DCGM ships prebuilt helper binaries (mnubergemm, nvbandwidth) and a vendored libcurand via Git LFS; `fetchFromGitHub` leaves only LFS pointer stubs, so drop the install rules that would install/RPATH-patch these absent blobs. **User-visible effect:** the optional `dcgmi diag` EUD / memory-bandwidth stress sub-tests that shell out to those helpers are unavailable — same as the previous nixpkgs package, which never resolved LFS either. Core hostengine, the exporter, and the standard diagnostic levels are unaffected. (Nix-specific.)
  - `dynamic-libs.patch`: link the system shared `jsoncpp`/`libevent`. (Nix-specific packaging choice.)
  - `fix-gcc15.patch`: EntityListHelpers iterator typo + missing `<unistd.h>` in gettid.h. (Suitable for upstreaming; not yet submitted.)
  - `fix-paths.patch`: re-map FHS paths that moved in 4.6.1 plus the coreutils binaries new unit tests exec directly. (Nix-specific.)
- Disable two new `PermissionCheck` unit tests that assert ownership of FHS system files absent in the sandbox.

**`prometheus-dcgm-exporter: 4.3.1-4.4.0 -> 4.8.4`**
- Track the new bare tag; `go.mod` now needs Go ≥ 1.27.1 → `buildGo127Module`.
- Set the version via `-ldflags -X main.BuildVersion` so `dcgm-exporter --version` reports the real version instead of the upstream `Filled by the build system` placeholder.
- Install the upstream metric-counter CSVs to `$out/share/dcgm-exporter/` (the Go build only produced the binary). This lets the exporter and the new module point `--collectors` at a stable store path rather than the source tree. See [NVIDIA/dcgm-exporter#684](https://github.com/NVIDIA/dcgm-exporter/issues/684).

**`nixos/prometheus-exporters: add dcgm exporter`**
- New `services.prometheus.exporters.dcgm`, built on the existing exporter framework (so it inherits the shared hardening baseline, firewall handling, and conventional `prometheus-dcgm-exporter.service` name).
- Uses `--disable-startup-validate` to skip the exporter's `ldconfig -p` library probe, which finds nothing on NixOS (no `ld.so.cache`) — no global `/sbin/ldconfig` shim required.
- Additional hardening on top of the framework baseline (informed by `systemd-analyze security`): `DevicePolicy=closed` with a generic NVIDIA `DeviceAllow` using the named character-device classes `char-nvidia`/`char-nvidia-uvm` (systemd resolves each name to its device major via `/proc/devices`, so one entry covers every GPU of that class without listing nodes), empty capability set, `SystemCallFilter=@system-service`, `ProtectProc=invisible`. `MemoryDenyWriteExecute` and `PrivateDevices` are deliberately relaxed (NVIDIA userspace needs W+X and the device nodes), and `ProcSubset=all` is kept (NVML reads `/proc/driver/nvidia/*`).
- **Loopback by default**: `listenAddress` defaults to `127.0.0.1` (via `mkDefault`) instead of the framework's `0.0.0.0`. GPU metrics are sensitive and `openFirewall=false` is not the only thing between them and the network (the host firewall may be disabled or already permit the port, and local containers/namespaces may reach it). Remote scraping selects a management address explicitly.
- Runs as root by default because the embedded hostengine needs it for its shared-memory segment; documented, with non-root noted as viable for non-profiling setups.
- **Profiling opt-in**: DCGM profiling (`DCGM_FI_PROF_*`/DCP) metrics require `CAP_SYS_ADMIN`, which the framework's empty `CapabilityBoundingSet` drops even for root — so running as root is *not* sufficient. The new `profilingMetrics.enable` (off by default) adds `CAP_SYS_ADMIN` to the bounding + ambient sets, and grants the `char-nvidia-caps` device class (the `/dev/nvidia-caps/*` nodes DCP uses) which `DevicePolicy=closed` would otherwise block. Off by default because the capability is broad and only data-center GPUs can serve these fields (consumer GPUs skip them regardless). The `char-nvidia-caps` device path is untested here (the validation host is a consumer GPU); documented as such.
- Optional `resourceLimits` (on by default): a single `memoryMaxMiB` ceiling from which `MemoryHigh` (7/8) and `GOMEMLIMIT` (4/5) are **derived**, so raising the ceiling for multi-GPU/MIG hosts scales all three together. Default `256 → 224 → 204` MiB: a long-running single-GPU exporter with all counters enabled was observed to peak near 170 MiB (see Testing), so this leaves real headroom rather than an arbitrarily large universal cap. `GOMEMLIMIT` bounds only Go-managed memory, so it sits at 80% (not higher) to leave room for the untracked CGO/NVML native allocations and keep peak RSS clear of the `MemoryHigh` throttle. `CPUQuota` and `GOMAXPROCS` are also exposed. Multi-GPU/MIG hosts raise `memoryMaxMiB` (or set `resourceLimits.enable = false`).
- **Swap disabled by default**: `resourceLimits` sets `MemorySwapMax=0`, so the exporter stays resident in RAM instead of paging out under `MemoryHigh` reclaim pressure — a latency-sensitive scrape target should not have its pages (or GPU-metric working data) pushed to disk swap. With swap off the effective guard-rail order is `GOMEMLIMIT` (Go GC) → `MemoryMax` (OOM), which is what bounds this Go workload anyway. `resourceLimits.allowSwap = true` restores swap for very memory-tight hosts that would rather page than take an OOM-kill.
- Options for `collectorsFile`, `enableAllMetrics`, `devices`, `collectInterval`, `enableExporterMetrics`, and `webConfigFile` (exporter-toolkit TLS / basic-auth), plus the framework's `listenAddress`/`port`/`openFirewall`/`extraFlags`. IPv6 `listenAddress` values are bracketed automatically for `--address`.
- Emits a build-time warning when `openFirewall` is enabled without `webConfigFile`, since that exposes GPU metrics unauthenticated over cleartext HTTP.

## Open questions for maintainers

These are the module defaults I'm least sure about and would value opinions on:

1. **Root by default.** The embedded hostengine needs root for its shared-memory segment, so `user = "root"` (heavily sandboxed). Non-root works for non-profiling setups. Is root-by-default acceptable here, or should the module default to a dedicated user and document the shared-memory caveat?
2. **`resourceLimits` on by default.** The memory guard-rails are sized from a single-GPU soak test; multi-GPU / MIG hosts must raise `memoryMaxMiB`. Is on-by-default the right call, or should limits be opt-in given GPU/MIG topology is unknown?
3. **Loopback `listenAddress` default.** `127.0.0.1` deviates from the framework's `0.0.0.0` for a sensitive metrics endpoint. Reasonable, or surprising versus the other exporters?

## Testing

Built and tested on **NixOS, x86_64-linux**, GPU **NVIDIA GeForce RTX 3070** (Ampere, sm_86).

- **`dcgm` @ CUDA 13** (`cudaPackages_13`, 13.3) — the submitted config: build OK, `ctest` **100% (1072/1072)**, install clean, all 8 `cuda13` diagnostic plugins present, `libdcgm.so.4.6.1` soname intact, CUDA verified absent from the runtime closure.
- **CUDA 12** — verified out-of-tree (with a keep-CUDA-12 variant of the pruning patch) that the rest of the patch set is not CUDA-major-specific; `cudaPackages_13` is the only supported target in this derivation.
- **`prometheus-dcgm-exporter`** — builds against the new `dcgm` (`-ldcgm`), `--version` reports `4.8.4`, and serves `DCGM_FI_*` metrics on `127.0.0.1:9400`.
- **NixOS module** — evaluated across default / IPv6 (bare `::1` and pre-bracketed `[::1]`) / all-metrics / larger-ceiling / resource-limits-off / profiling-enabled configurations; the generated `ExecStart`, device allow-list, sandbox directives, derived resource limits, capability set, and restart triggers assemble as intended (loopback default binds `127.0.0.1`; IPv6 renders `--address=[::1]:9400`; `memoryMaxMiB=256` derives `MemoryHigh=224M`/`GOMEMLIMIT=204MiB`/`MemorySwapMax=0`, and `resourceLimits.allowSwap=true` drops `MemorySwapMax`; `profilingMetrics.enable` adds `CAP_SYS_ADMIN` and `char-nvidia-caps rw`).
- **Live activation** — deployed on real hardware (`nixos-rebuild switch`): the service starts, initializes DCGM/NVML, builds its registry, and serves `DCGM_FI_*` metrics under the sandbox. With the defaults applied, `systemctl status` reports `high: 224M, max: 256M, swap max: 0B` and swap usage stays at 0B, confirming `MemorySwapMax=0` takes effect. Profiling (`DCGM_FI_PROF_*`) fields are correctly skipped on this consumer GPU.
- **Metric correctness (vs `nvidia-smi`)** — cross-checked the live `/metrics` output against `nvidia-smi` on the same GPU at the same moment; values agree to the digit: `DCGM_FI_DEV_GPU_TEMP` 35 = 35 °C, `DCGM_FI_DEV_FB_USED` 6329 = 6329 MiB, `DCGM_FI_DEV_GPU_UTIL` 0 = 0 %, `DCGM_FI_DEV_SM_CLOCK` 210 = 210 MHz, `DCGM_FI_DEV_MEM_CLOCK` 405 = 405 MHz; `DCGM_FI_DEV_POWER_USAGE` 19.69 W vs 19.66 W (sub-second sampling jitter). `DCGM_FI_DEV_MEMORY_TEMP` reads 0 (this consumer GPU does not expose HBM temp), and `FB_USED + FB_FREE` (7839 MiB) < 8192 MiB total reflects normal DCGM/driver-reserved accounting, not missing metrics.
- **No automated NixOS test is included**: the exporter needs a physical NVIDIA GPU to initialize DCGM/NVML, which the NixOS CI runners do not have (the VM-based `nixos/tests/prometheus-exporters.nix` harness would fail at service start), so it is validated on real hardware as above. This matches the existing `nvidia-gpu` exporter, which also ships without a test.
- **Load/soak** (informs the resource-limit defaults) — with all counters enabled, a 5-minute `siege` run (10 concurrent, no think-time) sustained **~2,384 req/s at 100% availability, 0 failed**, sub-100 ms tail latency. CPU stayed under a 4-core cap. That request rate is on the order of 10,000× a normal Prometheus scrape (≈1 req/15 s), so this is a deliberate stress test — the exporter and the `dcgm` library it links are stable well beyond any realistic production load.
- **Steady-state memory** — a longer single-GPU run under a normal 10 s scrape (all counters enabled) climbed from ~137 MiB to a peak near **170 MiB** over ~40 min. That observation is why the default `memoryMaxMiB` is **256** (→ `MemoryHigh=224M`, `GOMEMLIMIT=204MiB`), ≈1.5× the observed peak. A subsequent post-siege soak (swap-off, `GOMEMLIMIT` at 80%) plateaued at ~205 MiB current / 224.6 MiB peak with no upward drift — a stable working set, not a leak.
- `nixfmt-rfc-style` clean; `ci/nixpkgs-vet.sh master` → "Validated successfully"; `editorconfig-checker`, `statix`, and `deadnix` clean.

`nixpkgs-review` result
Command: `nixpkgs-review rev HEAD --extra-nixpkgs-config '{ allowUnfree = true; }'`
Commit: `63ef40e41e3f13a3ceaa1d9a4b80be9646ad2913`

**`x86_64-linux`** — ✅ 2 packages built: `dcgm`, `prometheus-dcgm-exporter`. ⏩ 2 blacklisted (standard): `nixos-install-tools`, `tests.nixos-functions.nixos-test`. Merged cleanly onto fresh upstream `master`.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Ran `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` — both packages built on `x86_64-linux` (see the `nixpkgs-review` result above).
- [x] Tested, as applicable:
  - `dcgm`: `ctest` 100% (1072/1072); runtime closure free of CUDA.
  - `prometheus-dcgm-exporter`: `--version` → 4.8.4; serves `DCGM_FI_*` metrics.
  - NixOS module: evaluated across the configurations above; live `nixos-rebuild switch` on an RTX 3070.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Added a release note where relevant. (N/A — new leaf packages/module.)

cc maintainers @de11n @despsyched @sinrohit-desco

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567739
base-commit: 67c827fc781ca0995d23cdb664a45c8ce8b2973e
