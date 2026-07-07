From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] documenso: 1.12.6 -> 2.14.0
Date: Tue, 07 Jul 2026 16:01:06 +0000
Message-ID: <539317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539317
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Documenso from 1.12.6 to 2.14.0 because the packaged release is far behind the current maintained upstream release. This keeps the build sandbox-friendly by removing the Inngest CLI dev dependency that downloads binaries during install, fetching the skia-canvas native prebuild as fixed-output Nix inputs, using a Turbo version that does not fail TLS setup before remote cache is disabled, and dropping incompatible musl sharp optional prebuilds from the installed closure. The update script is refreshed only enough to regenerate the JSON patch files for this bump. Upstream release: https://github.com/documenso/documenso/releases/tag/v2.14.0. This PR was prepared with AI assistance; see the commit trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Verified with `nix build .#legacyPackages.x86_64-linux.documenso --print-build-logs`, `nix-build /Users/seungwon/.claude/outputs/documenso-smoke.nix --no-out-link`, and `shellcheck pkgs/by-name/do/documenso/update-from-upstream.sh`. The smoke derivation imports `sharp`, `@node-rs/bcrypt`, `@node-rs/argon2`, `aws-crt`, `.prisma/client`, and `skia-canvas`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539317
base-commit: 6058d18ccd5f9886242fdcce11d6adc739d09fcf
