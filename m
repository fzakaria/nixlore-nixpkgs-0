From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jail-ai: init at 0.46.5
Date: Thu, 24 Sep 2026 14:31:26 +0000
Message-ID: <566530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566530
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[jail-ai](https://github.com/cyrinux/jail-ai) runs AI coding agents (Claude Code, Copilot CLI, Cursor Agent, Gemini CLI, Codex CLI, Jules CLI) inside podman containers, with the current directory mounted at `/workspace`, resource limits, and configurable network isolation.

It also ships an eBPF `cgroup_skb` filter that keeps a container from reaching the host's own IP addresses. That filter is on by default for every jail and jail creation fails when it cannot be loaded, so this PR packages it rather than leaving it out:

* **`jail-ai`** — builds the main binary plus `jail-ai-ebpf-loader`, the small privileged helper that loads the filter. Upstream builds the eBPF object in a container with a nightly toolchain and `-Zbuild-std=core`; that is unnecessary here, since our `rustc` already ships a prebuilt `core` for `bpfel-unknown-none`. A `preBuild` step builds it with stable `rustc` + `bpf-linker`, with `RUSTC_BOOTSTRAP=1` to unlock the `asm_experimental_arch` gate `aya-ebpf` needs. The object lands where the loader `include_bytes!`s it. `withEbpf = false` builds just `jail-ai`.
* **`programs.jail-ai`** — installs the package and a `security.wrappers` entry granting the loader `cap_bpf,cap_net_admin+ep`, replacing the `sudo setcap` step from upstream's install instructions. `jail-ai` finds the helper via `PATH`, which picks up `/run/wrappers/bin` first. The wrapper is world-executable by default, matching upstream's `setcap`; setting `group` narrows it to that group.

A NixOS test covers the parts that can actually break: `PATH` resolution as an unprivileged user, the capabilities and mode on the wrapper, that the loader clears its own capability check, and that setting `group` really does deny a non-member (the wrapper is `chmod 0000`'d before the symbolic `permissions` string is applied, so `0511` vs `0510` is the whole access gate). Building with `withEbpf = false` and enabling the module is caught by an assertion on `passthru.withEbpf` rather than a missing-file error.

Notes for reviewers:

* Packaged at tag `v0.46.5`, the latest release. Upstream did not bump `Cargo.toml` for that tag, so the tree self-reports 0.46.2; this is already fixed upstream (master is at 0.50.0), and the binary has no `--version` flag, so nothing user-visible contradicts the tag. `versionCheckHook` is omitted for that reason.
* Linux only for now. The released 0.46.5 has no Darwin backend at all — `src/backend/container_app.rs` and the `cfg(target_os)` guards around the eBPF paths landed on master in April, after the January release, so on 0.46.5 host blocking is unconditional and jail creation fails without the loader. I am listed as maintainer and will add `lib.platforms.darwin` in the version bump once upstream releases the Darwin backend.
* One test is skipped: `cli::tests::test_parse_mount` asserts `/tmp` is a valid bind mount source, which does not hold in the build sandbox. The other 64 pass.
* Built natively on x86_64-linux and, under emulation, on aarch64-linux; the NixOS test passes on x86_64-linux and instantiates for aarch64-linux, so native ARM builders cover it too. The package does not cross-compile: `rustc` only gains the `bpfel-unknown-none` target when it is not a `fastCross` build, so a cross toolchain cannot build the eBPF object (`can't find crate for core`). I left this as a hard failure rather than silently dropping the loader, since `programs.jail-ai` would otherwise reference a binary that is not there.
* The module deliberately does not enable podman — forcing `virtualisation.podman.enable` from a `programs.*` module seemed too intrusive, so the option description points at it instead. Happy to change this if reviewers prefer.


## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [x] aarch64-linux (under emulation)
  - [ ] aarch64-darwin (not a supported platform for this release, see above)
- Tested, as applicable:
  - [x] [NixOS tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests) in `nixos/tests`.
  - [x] Package tests at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR (`x86_64-linux`: 1 package built).
- [x] Tested basic functionality of all binary files in `./result/bin/`: `jail-ai --help`, and `jail-ai-ebpf-loader` both without capabilities (refuses) and through the wrapper inside the NixOS test (passes its capability check).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---

Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this pull request summary, and the commits it describes, were written with assistance from Claude Code (claude-opus-5). I have reviewed everything submitted here, built both commits, and run the NixOS test locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566530
base-commit: ae6de056544593ca2732fc2d16088ba4a6f4f612
