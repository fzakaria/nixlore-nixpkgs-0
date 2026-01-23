From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 04:46:03 +0000
Message-ID: <482922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `services.komodo-periphery` to support version 2.0.0 with new authentication mechanisms, reorganized configuration options, and enhanced security.
### Key changes:
  - Inbound mode options have been reorganized under `inbound.*` namespace:
    - `port` → `inbound.port`
    - `bindIp` → `inbound.bindIp`
    - `allowedIps` → `inbound.allowedIps`
    - `ssl.*` → `inbound.ssl.*`
    - `serverEnabled` → `inbound.serverEnabled`
  - `disableContainerExec` has been renamed to `disableContainerTerminals` (old name still works with a deprecation warning)
  - `passkeys` authentication is now deprecated in favor of the new `auth.privateKey` and `auth.corePublicKeys` mechanism
  - New outbound mode configuration options are available under `outbound.*` for Periphery-initiated connections
  - **Security enhancement**: All sensitive data is now passed via runtime environment variables instead of being written to configuration files. New `*File` options (`passkeyFiles`, `outbound.onboardingKeyFile`) integrate seamlessly with secrets management tools like agenix and sops-nix. For fields that natively support the `file:` prefix (`auth.privateKey`, `auth.corePublicKeys`), users can reference secret files directly in their configuration.
  - New options: `binaryPath` for custom Periphery binary paths, and `dockerHost` for alternative container runtimes (e.g., Podman)
  - All old configuration options remain compatible with deprecation warnings, but users are encouraged to migrate to the new structure

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/482922
base-commit: acb48482f5398064f60ac5cdf3deb98e052fef5d
