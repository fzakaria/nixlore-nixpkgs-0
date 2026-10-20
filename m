From: "Momi-V" <Momi-V@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-bash-completions: Fix nix-store --gc completion for --print-roots
Date: Tue, 20 Oct 2026 19:34:47 +0000
Message-ID: <576520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576520
X-GitHub-Login: Momi-V
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autocomplete exclusion group for --print-roots used spaces instead of pipe
separators: `(- --print* --delete)--print-roots` instead of   `(-|--print*|--delete)--print-roots`.

Which caused autocomplete to make incorrect suggestions when running:
```
$  nix-store --gc --<TAB>
--delete)--print-roots  --include               --option                --print-dead            --version
--help                  --max-freed             --print*                --print-live            
```
Fix: replace the two spaces with pipe characters to match the other
three entries in nix_gc_common:
```
     local -a nix_gc_common=(
-        '(- --print* --delete)--print-roots'
+        '(-|--print*|--delete)--print-roots'
             '(-|--print*|--delete)--print-live'
             '(-|--print*|--delete)--print-dead'
             '(-|--print*|--delete)--delete'
```
Upstream has been dead since Feb 9, 2020, there are already two other patches in nixpkgs,
one local and one pulled from an abandoned upstream PR.

Tested with a local overlay (https://github.com/Momi-V/NixOS/commit/3024f0c70c1aded8963d8761a2c7a18a074e6f1d), will try out nixpkgs-review once PR is open

EDIT: More details at: https://github.com/NixOS/nix/issues/16069 (I originally thought this was a nix issue)

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576520
base-commit: 0e83364074ed881ee4455f71e2c54f82297e2c6f
