From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/check-meta: verify that licenses aren't derivations
Date: Mon, 11 May 2026 02:13:44 +0000
Message-ID: <518906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518906
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other things, `zlib` is a license, and it's difficult to debug the eval errors that occur when that derivation gets added to meta.licenses instead of the license.

See https://matrix.to/#/!EoslJfrUGMtQOAfnht:lassul.us/$NtdQVzc0lg-lhTdYTTQSIpXG_Pnuql5DfJljZzg9Law?via=nixos.org&via=matrix.org&via=catgirl.cloud and follow-ups.

Replaces:
```
       Last 25 log lines:
       >              | ^
       >            55|   version = "2";
       >
       >        … while evaluating attribute 'packages'
       >          at /nix/store/0x9x3wk1qbkz10ir1r8vfnssp9g5yq5x-source/pkgs/top-level/packages-info.nix:56:3:
       >            55|   version = "2";
       >            56|   packages = lib.listToAttrs (generateInfo [ ] (lib.recurseIntoAttrs pkgs));
       >              |   ^
       >            57| }
       >
       >        … while evaluating package set attribute path 'vgmtrans'
       >
       >        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
       >
       >        error: stack overflow; max-call-depth exceeded
       >        at /nix/store/0x9x3wk1qbkz10ir1r8vfnssp9g5yq5x-source/lib/lists.nix:477:15:
       >           476|   */
       >           477|   remove = e: filter (x: x != e);
       >              |               ^
       >           478|
```
With:
```
       error: Refusing to evaluate package 'vgmtrans-1.3' in /home/m/nixpkgs/pkgs/by-name/vg/vgmtrans/package.nix:53 because it has an invalid meta attrset:
         - vgmtrans.meta.license: Invalid value; expected union<listOf<union<intersection<attrsOf<any>,not<isDerivation>>,string>>,union<intersection<attrsOf<any>,not<isDerivation>>,string>>, got
           [
             <derivation zlib-1.3.2>
             {
               deprecated = false;
               free = true;
               fullName = "libpng License";
               licenseType = "simple";
               redistributable = true;
               shortName = "libpng";
               spdxId = "Libpng";
               url = "https://spdx.org/licenses/Libpng.html";
             }
             {
               deprecated = false;
               free = true;
               fullName = "BSD 3-clause \"New\" or \"Revised\" License";
               licenseType = "simple";
               redistributable = true;
               shortName = "bsd3";
               spdxId = "BSD-3-Clause";
               url = "https://spdx.org/licenses/BSD-3-Clause.html";
             }
           ]
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/518906
base-commit: be6d22d2f38f41c8a7babff923467acb97914597
