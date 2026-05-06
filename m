From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Wed, 06 May 2026 23:10:34 +0000
Message-ID: <517473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactors paperless to allow for better overriding the version, as well as adding `nix-update-script` parameters to auto-update the frontend deps.

The diff looks big, but mostly just because git gets confused by indentation changes. Split it into a handful of commits for easier reviewing.

The last commit is the only one that changes the derivation, all others cause no rebuild. (the final build is also unaffected, the change is purely nix-stuff)

This allows for example to build paperless v3;
```nix
(paperless-ngx.override {
  pythonPackageOverrides =
    if pythonPackageOverrides != null then
      pythonPackageOverrides
    else
      final: prev: {
        django = prev.django_5;

        # Drop the fido2 patch, paperless v3 uses latest v2

        # tesseract5 may be overwritten in the paperless module and we need to propagate that to make the closure reduction effective
        ocrmypdf = prev.ocrmypdf.override { tesseract = tesseract5; };
      };
}).overrideAttrs
  (prev: {
    version = "3.0.0-beta.rc1";

    src = fetchFromGitHub {
      inherit (prev.src) owner repo tag;
      hash = "sha256-dnPv+QUOm55bS8Ysk0cw4o9nP2pGRw16gF0G0kboxPU=";
    };

    frontend = prev.frontend.overrideAttrs (prevFrontend: {
      pnpmDeps = fetchPnpmDeps {
        inherit (prevFrontend.pnpmDeps)
          pnpm
          fetcherVersion
          src
          version
          ;
        inherit (prev) pname;
        hash = "sha256-MC1ODaAXh1ukWGzZ/7cPV3m6cBMqlVRz/83AmSM5EKI=";
      };
    });

    # Other compat overrides omitted
  })
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/517473
base-commit: 6b5ddf3ef95465ea182f39e4a22d42bc62d0104f
