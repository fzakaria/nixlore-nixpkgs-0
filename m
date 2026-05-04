From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/cloudflare-ddns: Security harden the service & Support API token files containing only the token
Date: Mon, 04 May 2026 21:28:24 +0000
Message-ID: <516642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516642
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service does not require a lot of permissions so a lot of sandboxing can be enabled without any problem.
- The [upstream docker-compose.yaml](https://github.com/favonia/cloudflare-ddns#-step-1-updating-the-compose-file) also enables similar sandboxing capabilities.

The `credentialsFile` option was documented as required to be readable by the service user, but that is not necessary (`EnvironmentFile=` can read root-owned files).
- I also added a new `apiTokenFile` option to allow users that already have a file containing only the token to use it here, instead of requiring them to maintain multiple files with the same token.

The `Environment=` section has been simplified a lot by using the `environment` option.

The PR is marked as draft because it contains potentially breaking changes and the `master` branch is currently restricted until the 2026-05-18 as per the 26.05 release, but it can still be reviewed in the meantime.
- Once it has been unrestricted, I will move the added release notes to the new file and remove the draft marker on the PR.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/516642
base-commit: fd69e01924b62f5bf572309bb32d0e6cd66a1c66
