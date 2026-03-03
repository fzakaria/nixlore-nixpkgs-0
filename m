From: "c6rg0" <c6rg0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ventoy: restored and updated patch file
Date: Tue, 03 Mar 2026 17:37:05 +0000
Message-ID: <496283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496283
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
- Restored and updated a patch file that I removed last commit, causing issues with the ash shell and potentially other functionality.

## How to reproduce problem (until this gets merged)
- `$ nix-shell -p ventoy`
- `[nix-shell:~]$ sudo ventoy -u /dev/sda`
> [sudo] password for user:
> **********************************************
>      Ventoy: 1.1.10  x86_64
>      longpanda admin@ventoy.net
>      https://www.ventoy.net
>**********************************************
>
> /nix/store/bqrqcng00svpphcpxqp88wqcz53d6jh0-ventoy-1.1.10/share/ventoy/Ventoy2Disk.sh: > line 45: ./log.txt: Read-only file system
> /nix/store/bqrqcng00svpphcpxqp88wqcz53d6jh0-ventoy-1.1.10/share/ventoy/Ventoy2Disk.sh: > line 46: ./log.txt: Read-only file system
> /nix/store/bqrqcng00svpphcpxqp88wqcz53d6jh0-ventoy-1.1.10/share/ventoy/Ventoy2Disk.sh: > line 49: ./log.txt: Read-only file system
> chmod: changing permissions of './tool/x86_64': Read-only file system
> chmod: changing permissions of './tool/x86_64/vlnk': Read-only file system
> chmod: changing permissions of './tool/x86_64/V2DServer': Read-only file system
> chmod: changing permissions of './tool/x86_64/vtoycli': Read-only file system
> chmod: changing permissions of './tool/x86_64/vtoygpt': Read-only file system
> chmod: changing permissions of './tool/x86_64/Plugson': Read-only file system
> /nix/store/bqrqcng00svpphcpxqp88wqcz53d6jh0-ventoy-1.1.10/share/ventoy/Ventoy2Disk.sh: line 79: ash: command not found

> [nix-shell:~]$ # at this point the program has crashed

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496283
base-commit: 2e8d0cc27c939bac6e3969758945eefdb181956b
