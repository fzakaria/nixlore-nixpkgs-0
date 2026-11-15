From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llrCUDA: build for `cudaCapabilities` instead of `sm_61`
Date: Sun, 15 Nov 2026 20:40:48 +0000
Message-ID: <588739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588739
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUDA 13 removed `sm_61`, which [the upstream Makefile hard-codes for the link step](https://github.com/primesearch/llrCUDA/blob/8131f37096d11abcdf1f124d42037562177b4249/Makefile#L6-L9).

Now we pass `cudaPackages.flags.gencodeString` to every `nvcc` call instead.

Assisted-By: Claude Opus 5.5

Issue discovered while working on #587421

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A llrCUDA
/nix/store/nw6ffrdbddzm493rvhmirs503hvvwcd2-llrCUDA-4.0.0

$ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure -f . cudaPackages.cuda_cuobjdump -c cuobjdump --list-elf result/bin/llrCUDA | grep -o "sm_[0-9]*" | sort -uV | tr "\n" " "
sm_75 sm_80 sm_86 sm_89 sm_90 sm_100 sm_103 sm_107 sm_120 sm_121 
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ WORK=$(mktemp -d); for n in 12676 12677; do ./result/bin/llrCUDA -w"$WORK" -d -q"3*2^$n-1" | tr "\r" "\n" | grep -E "is (not )?prime"; done
3*2^12676-1 is prime! (3817 decimal digits)  Time : 1.294 sec.
3*2^12677-1 is not prime.  RES64: 88DB138B79B8C1A7.  Time : 1.390 sec.

$ WORK=$(mktemp -d); ./result/bin/llrCUDA -w"$WORK" -q"3*2^86860-1" > /dev/null & sleep 4; nvidia-smi --query-compute-apps=process_name,used_memory --format=csv,noheader | grep llrCUDA; kill %1
[1] 2696146
./result/bin/llrCUDA, 200 MiB
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 588739 --no-shell --print-result

================================================================================
PR #588739: llrCUDA: build for `cudaCapabilities` instead of `sm_61`
================================================================================
Author: 81reap
Branch: 81reap:llrCUDA-fix-cuda-13 -> NixOS:master
State: open
Status: Draft

[...]

--------- Report for 'x86_64-linux' ---------
1 package built:
llrCUDA

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-588739-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588739`
Commit: `ec1d348cdd6f79b8bdbe1a60f47c9612e1c7a888`

---
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>llrCUDA</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-588739-1/nixpkgs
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
GitHub: https://github.com/NixOS/nixpkgs/pull/588739
base-commit: c97f82bb9756feffed97b4d96b82a6f0ad66a564
