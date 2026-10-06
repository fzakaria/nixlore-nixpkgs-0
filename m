From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] dolibarr: support extra fonts + passthru script to make compatible fonts
Date: Tue, 06 Oct 2026 15:28:48 +0000
Message-ID: <570923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570923
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all languages are English. ASCII is too limiting. These PHP-based projects expect you to modify the source, which means we need to do that in the sandbox before it’s readonly. The code is gnarly, but the UX ends up looking okay & can look around for fonts that match typical patterns. Here’s my Dolibarr NixOS module:
```nix
{ config, pkgs, lib, ... }:

{
  services.dolibarr = {
    enable = lib.mkDefault true;
    package = pkgs.dolibarr.override {
      extraPDFFonts = pkgs.dolibarr.mkTCPDFFont {
        name = "freesans";
        src = pkgs.freefont_ttf;
        findFilePrefix = "FreeSans";
      };
      fontForLanguage.en_US = "freesans";
    };
    domain = "dolibarr.$DOMAIN";
    database = {
      type = "postgresql";
      port = config.service.postgresql.port;
      createLocally = true;
    };
    h2o = {
      tls.policy = "only";
      acme.useHost = "$DOMAIN";
    };
  };
}
```
& I was finally able to render non-ASCII characters. I tested FreeSans & M+ 1.

LLM was used to help double-check & troubleshoot my commits related to the `runCommand`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570923
base-commit: ae797d5b234de3e028fe48b894a0c2273ed17bde
