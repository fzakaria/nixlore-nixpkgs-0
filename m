From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xmrig cuda cuda arch
Date: Wed, 18 Nov 2026 01:40:44 +0000
Message-ID: <589722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589722
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **xmrig-cuda: fix build with CUDA 13**
> CUDA 13 removed compute capabilities below 7.5, but [xmrig-cuda builds for 5.0 and up by default](https://github.com/xmrig/xmrig-cuda/blob/861e49d24797dce63e6eb8590c86ddd2eb5e81ab/cmake/CUDA.cmake#L17-L61). It also removed [`cudaDeviceProp::clockRate` and `memoryClockRate`](https://github.com/xmrig/xmrig-cuda/blob/861e49d24797dce63e6eb8590c86ddd2eb5e81ab/src/cuda_extra.cu#L554-L555).
> Now we apply upstream's fix for CUDA 13 from xmrig/xmrig-cuda#216 and pass `cudaPackages.flags.cmakeCudaArchitecturesString` as `CUDA_ARCH`, so the plugin builds for `cudaCapabilities`.
- **xmrig-cuda-mo: fix build with CUDA 13**
> The MoneroOcean fork has the same failures. Upstream's fix applies cleanly to it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A xmrig-cuda -A xmrig-cuda-mo
/nix/store/angrwgs2wbi3jwqfyf2cw5nqz48451jj-xmrig-cuda-6.22.1
/nix/store/3qhp6yl90gvi2ph5xfy18hlx5lg99k3l-xmrig-cuda-mo-6.22.1-mo1
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ for p in xmrig-cuda xmrig-cuda-mo; do $(NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A cudaPackages.cuda_cuobjdump)/bin/cuobjdump --list-elf $(NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A $p)/lib/libxmrig-cuda.so | grep -oE "sm_[0-9]+a?" | sort -uV | tr '\n' ' '; echo; done
sm_75 sm_80 sm_86 sm_89 sm_90 sm_100 sm_103 sm_107 sm_120 sm_121 
sm_75 sm_80 sm_86 sm_89 sm_90 sm_100 sm_103 sm_107 sm_120 sm_121 

# The plugin refuses a driver older than its runtime, and this driver supports CUDA 13.2, so these are built against cudaPackages_13_2.
# Port 9 is closed, so xmrig loads the plugin and lists the GPUs without reaching a pool. The clock rates come from the patched code.
$ for pair in "xmrig xmrig-cuda" "xmrig-mo xmrig-cuda-mo"; do set -- $pair; plugin=$(nix-build --no-out-link -E "with import ./. { config = { allowUnfree = true; cudaCapabilities = [ \"8.9\" ]; }; }; $2.override { cudaPackages = cudaPackages_13_2; }"); timeout 15 $(nix-build --no-out-link -A $1)/bin/xmrig --no-cpu --cuda --cuda-loader=$plugin/lib/libxmrig-cuda.so --no-color -o 127.0.0.1:9 2>&1 | grep -E "CUDA|nvidia"; done
 * CUDA         13.2/13.2/6.22.1
 * CUDA GPU     #0 06:00.0 NVIDIA RTX 4000 SFF Ada Generation 1560/7001 MHz smx:48 arch:89 mem:15586/20015 MB
Terminated                 timeout 15 $(nix-build --no-out-link -A $1)/bin/xmrig --no-cpu --cuda --cuda-loader=$plugin/lib/libxmrig-cuda.so --no-color -o 127.0.0.1:9 2>&1 | grep -E "CUDA|nvidia"
 * CUDA         13.2/13.2/6.22.1-mo1
 * CUDA GPU     #0 06:00.0 NVIDIA RTX 4000 SFF Ada Generation 1560/7001 MHz smx:48 arch:89 mem:15511/20015 MB
[2026-11-17 20:43:13.270]  nvidia   use profile  cn/2  (1 thread) scratchpad 2048 KB
[2026-11-17 20:43:13.590]  nvidia   READY threads 1/1 (320 ms)
Terminated                 timeout 15 $(nix-build --no-out-link -A $1)/bin/xmrig --no-cpu --cuda --cuda-loader=$plugin/lib/libxmrig-cuda.so --no-color -o 127.0.0.1:9 2>&1 | grep -E "CUDA|nvidia"
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 589722 --no-shell --print-result

================================================================================
PR #589722: xmrig cuda cuda arch
================================================================================
Author: 81reap
Branch: 81reap:xmrig-cuda-cuda-arch -> NixOS:master
State: open
Status: Draft

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/589722
--------- Report for 'x86_64-linux' ---------
2 packages built:
xmrig-cuda xmrig-cuda-mo

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-589722-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589722`
Commit: `d73c62633b9f3476781d6366b4d1315971e1e117`

---
### `x86_64-linux`
<details>
  <summary>✅ 2 packages built:</summary>
  <ul>
    <li>xmrig-cuda</li>
    <li>xmrig-cuda-mo</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-589722-1/nixpkgs
```
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589722
base-commit: d02fad7fb84188a42ec5f647ee494c0edbc302a9
