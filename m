From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/terraform-backend: init module
Date: Fri, 21 Aug 2026 09:02:40 +0000
Message-ID: <554986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554986
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a NixOS module and a VM test for [`pkgs.terraform-backend`](https://github.com/nimbolus/terraform-backend), a Terraform/OpenTofu HTTP state backend. The package had no module and no test, so nothing exercised it in CI.

The module sets two defaults that differ from the upstream package, because Terraform state maps the infrastructure and frequently holds credentials:

- `LISTEN_ADDR` and `METRICS_LISTEN_ADDR` listen on the loopback interface. The `basic` authentication backend accepts every password, so an all-interfaces default gives every host on the network full access to the state.
- `FORCE_UNLOCK_ENABLED` is `false`. A force unlock lets one client interrupt the apply of a different client.

Assertions catch the three configurations that fail at run time: the `local` KMS backend with no key, `AUTH_JWT_OIDC_ISSUER_URL` (which makes every request fail as of version 0.2.3), and `openFirewall` with an address that has no numeric port. Warnings catch a key in the Nix store, and shared storage with the in-process `local` lock backend, which cannot exclude a second instance.

The test drives the backend with a real OpenTofu client through the full lock, get, put and unlock path. It runs OpenBao on the same node and authenticates with the `jwt` backend, because `basic` is not access control. It writes the encryption key at run time, as a secret manager does. To show that the state is encrypted at rest, the test first greps the plain text from `tofu state pull` for the generated password, which proves that the grep can hit, and then greps the stored state for the same value, which must not hit. A last subtest shows the authorization path: a token that claims a different project gets 403, a `basic` request gets 403, and the correct token gets 200 as the positive control.

Assisted-by: Claude:claude-fable-5-1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. - `nix-build -A nixosTests.terraform-backend`
  - [x] [Package tests] at `passthru.tests`. - `nix-build -A terraform-backend.tests.nixos`
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554986
base-commit: cc4da9e80b45a81d52b8d19d098ab21e4ac44746
