From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] keycloak.plugins: add keycloak-home-idp-discovery, apple-identity-provider-keycloak
Date: Tue, 14 Jul 2026 08:29:31 +0000
Message-ID: <541731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541731
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two widely-used + actively-maintained Keycloak plugins:

- `keycloak-home-idp-discovery` (redirect users to their home IdP by email domain, 340 stars)
- `apple-identity-provider-keycloak` (Sign in with Apple, 290 stars)

The `nixpkgs-review` failure for `apple-identity-provider-keycloak` on aarch64-darwin ("Could not connect to the Gradle daemon") seems to be caused by the CI macOS runner. On my `aarch64-darwin` machine Gradle connects normally and produces `apple-identity-provider-1.17.0.jar`. I think the runner's sandboxed Gradle daemon just can't reach itself over loopback here.

See also (unrelated):
- https://github.com/NixOS/nixpkgs/pull/541722
- https://github.com/NixOS/nixpkgs/pull/541716
- https://github.com/NixOS/nixpkgs/pull/541744

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541731
base-commit: c4a4f9aaff736e5b0706dcc501b8f479548a4972
