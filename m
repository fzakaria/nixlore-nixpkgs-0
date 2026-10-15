From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blackfire: throw on unsupported PHP version instead of failed attr lookup
Date: Thu, 15 Oct 2026 09:49:17 +0000
Message-ID: <574376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574376
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/570303#issuecomment-6187639285

Before:
```
error:
       … while calling the 'listToAttrs' builtin
         at /nix/store/7d27fmgafxmkn023136aca8853vbsxfl-source/loadMetaFromPath.nix:42:3:
           41| in
           42|   pkgs.lib.listToAttrs filtered
             |   ^
           43|
       … while calling the 'filter' builtin
         at /nix/store/7d27fmgafxmkn023136aca8853vbsxfl-source/loadMetaFromPath.nix:40:14:
           39|     (pkgs.lib.splitString "\n" (pkgs.lib.fileContents universeFile));
           40|   filtered = pkgs.lib.filter (x: x != null) versions;
             |              ^
           41| in
       (stack trace truncated; use '--show-trace' to show the full, detailed trace)
       error: attribute '"8.6"' missing
       at /nix/store/l2k546y70ydkmlv369dh2gjhfsrinn2b-source/pkgs/by-name/bl/blackfire/php-probe.nix:73:14:
           72|       }_${hashes.${system}.system}-php-${builtins.replaceStrings [ "." ] [ "" ] phpMajor}.so";
           73|       hash = hashes.${system}.hash.${phpMajor};
             |              ^
           74|     };
       Did you mean one of 8.1, 8.2, 8.3, 8.4 or 8.5?
```
After:
```
  error:
         … while evaluating the attribute 'extensions.blackfire.src.outPath'
           at
  /home/piotr/projects/opensource/nixos-nixpkgs/pkgs/by-name/bl/blackfire/php-probe.nix:84:3:
             83|
             84|   src = makeSource {
               |   ^
             85|     inherit system phpMajor;

         … while calling a functor (an attribute set with a '__functor' attribute)
           at
  /home/piotr/projects/opensource/nixos-nixpkgs/pkgs/by-name/bl/blackfire/php-probe.nix:69:5:
             68|     in
             69|     fetchurl {
               |     ^
             70|       url =
  "https://packages.blackfire.io/binaries/blackfire-php/${version}/blackfire-php-${

         (stack trace truncated; use '--show-trace' to show the full, detailed trace)

         error: php-blackfire: unsupported PHP version 8.6 on x86_64-linux

  The trace is truncated by default. Add --show-trace to the same command if you want the full one.
```
## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574376
base-commit: 64f50bd621531aa5a9b5f607c8b01617b4e71796
