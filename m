From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cudaPackages.nccl-ep: 2.32.6-1 -> 0.3.0, fetch from nccl-extensions
Date: Sun, 15 Nov 2026 22:23:21 +0000
Message-ID: <588778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588778
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NCCL 2.32.6 moved contrib/nccl_ep to NVIDIA/nccl-extensions.

Now we fetch nccl-extensions-v0.2.0 release instead. It ships NCCL EP 0.3.0. The package now uses the library's own version instead of copying NCCL's.

Assisted-By: Claude Opus 5.5

Found wile working on #587421

Also adds @81reap as a maintinaer of the package.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A cudaPackages_12_9.nccl-ep -A cudaPackages.nccl-ep
/nix/store/2jhi136qrzqja0y32pjkb27zfzxc6x5w-cuda12.9-nccl-ep-0.3.0
/nix/store/2p72gxfymhr9idkw6862b7hhy8djh6bz-cuda13.5-nccl-ep-0.3.0
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```nccl-ep-version.c
#include <stdio.h>
#include <nccl_ep.h>

int main(void) {
  int version = 0;
  ncclResult_t result = ncclEpGetVersion(&version);
  printf("header %d, library %d, %s\n", NCCL_EP_VERSION_CODE, version, ncclGetErrorString(result));
  return result != ncclSuccess || version != NCCL_EP_VERSION_CODE;
}
```
```bash
$ for v in 12_9 13_5; do NIXPKGS_ALLOW_UNFREE=1 nix-shell -I nixpkgs=. -p cudaPackages_$v.nccl-ep cudaPackages_$v.nccl cudaPackages_$v.cuda_cudart cudaPackages_$v.cuda_nvcc --run "cc nccl-ep-version.c -lnccl_ep -lnccl -o nccl-ep-version-$v" || break; done
Sourcing fix-elf-files.sh
Sourcing fix-elf-files.sh

$ for v in 12_9 13_5; do ./nccl-ep-version-$v || break; done
header 300, library 300, no error
header 300, library 300, no error

$ nix shell nixpkgs#glibc.bin -c ldd nccl-ep-version-13_5 | grep -E "nccl|libcuda"
        libnccl_ep.so.0 => /nix/store/2p72gxfymhr9idkw6862b7hhy8djh6bz-cuda13.5-nccl-ep-0.3.0/lib/libnccl_ep.so.0 (0x00007182a5c00000)
        libnccl.so.2 => /nix/store/xrds5kyzrdf9ga0d6ah9w3fyfd5mz1r9-cuda13.5-nccl-2.32.6-1/lib/libnccl.so.2 (0x0000718296c00000)
        libcuda.so.1 => /run/opengl-driver/lib/libcuda.so.1 (0x0000718291000000)
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 588778 --no-shell --print-result

================================================================================
PR #588778: cudaPackages.nccl-ep: 2.32.6-1 -> 0.3.0, fetch from nccl-extensions
================================================================================
Author: 81reap
Branch: 81reap:cudaPackages-nccl-ep-nccl-extensions -> NixOS:master
State: open
Status: Draft

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/588778
--------- Report for 'x86_64-linux' ---------
1 package built:
cudaPackages.nccl-ep

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-588778-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588778`
Commit: `6f0e75e9f70b9393b26138326d0fbdd523afd904`

---
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>cudaPackages.nccl-ep</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-588778-1/nixpkgs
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
GitHub: https://github.com/NixOS/nixpkgs/pull/588778
base-commit: dab2ff97572741985ab6e95f6384f300dfc5e82b
