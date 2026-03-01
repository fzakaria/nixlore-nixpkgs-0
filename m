From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oathkeeper: fix ldflags for build info
Date: Sun, 01 Mar 2026 02:46:48 +0000
Message-ID: <495402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495402
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* version and commit changed to `oathkeeper/x/version.go` since at least ~0.31.0
* add self as maintainer for oathkeeper

Resolves NixOS/nixpkgs#495394

---

before:
```
❯ nix-shell -p oathkeeper
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this path will be fetched (9.74 MiB download, 40.12 MiB unpacked):
  /nix/store/n68q2acj3s3q9cj1jmp2fwrg9irzx03w-oathkeeper-0.40.9
copying path '/nix/store/n68q2acj3s3q9cj1jmp2fwrg9irzx03w-oathkeeper-0.40.9' from 'https://cache.nixos.org'...

[nix-shell:~/Developer] oathkeeper version
Version:    master
Git Hash:   undefined
Build Time: undefined
```
after:
```
[nix-shell:~/.cache/nixpkgs-review/pr-495402]$ results/oathkeeper-aarch64-darwin/bin/oathkeeper version
Version:    0.40.9
Git Hash:   c75695837f170334b526359f28967aa33d61bce6
Build Time: undefined
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/495402
base-commit: 3f286702a0c5fe9a5750577aa3615c981684671d
