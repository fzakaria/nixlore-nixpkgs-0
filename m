From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: handle null replaceStdenv as identity
Date: Sun, 18 Jan 2026 19:25:41 +0000
Message-ID: <481399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481399
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

replaceStdenv is defined as nullOr (functionTo package) with null as default,
but custom stdenv stage unconditionally applied it as a function.
```nix
       … in the left operand of the update (//) operator
         at «github:NixOS/nixpkgs/e4bae1bd10c9c57b2cf517953ab70060a828ee6f?narHash=sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc%3D»/pkgs/stdenv/booter.nix:100:18:
           99|       args' = args // {
          100|         stdenv = args.stdenv // {
             |                  ^
          101|           # For debugging

       … while evaluating the attribute 'stdenv'
         at «github:NixOS/nixpkgs/e4bae1bd10c9c57b2cf517953ab70060a828ee6f?narHash=sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc%3D»/pkgs/stdenv/custom/default.nix:31:5:
           30|     inherit config overlays;
           31|     stdenv =
             |     ^
           32|       assert vanillaPackages.stdenv.hostPlatform == localSystem;

       error: attempt to call something which is not a function but null: null
       at «github:NixOS/nixpkgs/e4bae1bd10c9c57b2cf517953ab70060a828ee6f?narHash=sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc%3D»/pkgs/stdenv/custom/default.nix:34:7:
           33|       assert vanillaPackages.stdenv.targetPlatform == localSystem;
           34|       config.replaceStdenv { pkgs = vanillaPackages; };
             |       ^
           35|   })
Error: Process completed with exit code 1.

```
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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/481399
base-commit: a0f61a292be7d30f10687d02e638acc8e96bb61e
