From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/keycloak: update with better systemd-creds support via ImportCredential
Date: Mon, 19 Jan 2026 20:50:01 +0000
Message-ID: <481753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481753
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of passing secrets to keycloak via filesystem paths and LoadCredentials, we use credential names and ImportCredentials. This is more flexible, allowing credentials to be resolved by different systemd mechanisms, and allowing encrypted creds to be used.

### Alternatives

#### Disable a credential by setting it to null

This would mean e.g. folding the `passwordCredential` and `enablePassword` options into a single option, with `null` representing disabling the password. But then we have to pick either "default disabled" or have a "default name", we can't have it both ways. Meaning we'd either remove the default names like `keycloak.db_password` and always expect the user to configure a name, or we'd keep the default name and if the user wants to disable a cred they must explicitly set it to null.

#### No name options at all

We could go the other way and remove the `passwordCredential`, `sslCertCredential`, etc. options and prescribe that credential's must be passed in with the default names.

This is maybe a bit less flexible as you then can't easily support using the same credential between multiple services that expect it by different names.

The generic _secret options could be specified as `my_keycloak_option._secret = true` and then the credential name derived as `keycloak.settings.my_keycloak_option`.

#### No enable options

We could remove the `enablePassword`, `enableSSL` options and say that whether these options are enabled is determined dynamically by the presence of the appropriate credentials.

This is arguably less safe as there is no verification that the intended secrets are provided... if creds get misconfigured accidentally and stop being presented to the service it may just silently continue to work with e.g. passwords or certs accidentally disabled.

#### No name *or* enable options

As both of the above, and now there are no options relating to secrets. The generic _secret options could still be handled with a single glob pattern e.g. `ImportCredential = "keycloak.settings.*"` and dynamically mapped into the settings. This makes configuration a bit more dynamic and a bit more complex to add to the config - we can't statically template them and use `replace-secret`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/481753
base-commit: 4429d46444ab87829099380f06fd6d08abb7caca
