From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] invoiceplane: 1.7.1 -> 1.7.2
Date: Fri, 28 Aug 2026 12:54:22 +0000
Message-ID: <557374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557374
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/InvoicePlane/InvoicePlane/releases/tag/v1.7.2

This is update contains high security fixes but is also breaking.

Custom template file names need to get whitelisted with the `CUSTOM_INVOICE_TEMPLATES_PDF` and might also need to get updated to match the new helper functions used in the [upstream default template](https://github.com/InvoicePlane/InvoicePlane/blob/develop/application/views/invoice_templates/pdf/InvoicePlane.php).
```
services.invoiceplane = {
  webserver = "nginx";
  sites."localhost" = {
    enable = true;
    invoiceTemplates = [ invoiceplane-template-vtdirektmarketing ];
    settings = {
      IP_URL = "http://localhost:8080";
      CUSTOM_INVOICE_TEMPLATES_PDF = "vtdirektmarketing";
    };
  };
};
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557374
base-commit: 84e56bf5e919f86ab5309ebc00edd188752aad25
