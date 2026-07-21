From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ocamlPackages.{ppx_css,bonsai}: unbreak the Jane Street 0.17 web stack
Date: Tue, 21 Jul 2026 04:46:45 +0000
Message-ID: <544069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544069
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreaks `ocamlPackages.ppx_css` — and with it `bonsai`: a one-line patch
to ppx_css's vendored CSS lexer for sedlex ≥ 3.5, a one-line cohttp-async_5_3
fix for bonsai's closure (completing #411517), and a comment documenting
why the scope pins js_of_ocaml 5.9.1.

Verified on x86_64-linux at c2b4dd086cfddacf79cd1394f72c9ef9906dfd9b:

```
nix-build -A ocaml-ng.ocamlPackages_5_2.ppx_css   # builds; result/bin/css_inliner runs
nix-build -A ocaml-ng.ocamlPackages_5_2.bonsai    # builds
```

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
- [x] Follows the [automation/AI policy]: prepared with LLM assistance (Claude Code; model
  Claude Fable 5), `Assisted-by:` trailers on the commits; build-verified as above and
  reviewed by the submitting human.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/544069
base-commit: c4e0120b295daaac44f245f1c50ec06e844fe53b
