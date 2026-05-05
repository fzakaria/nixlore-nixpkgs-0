From: "niklasravnsborg" <niklasravnsborg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pulumi: 3.192.0 -> 3.234.0
Date: Tue, 05 May 2026 12:53:00 +0000
Message-ID: <516851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516851
X-GitHub-Login: niklasravnsborg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the new `pulumi-bun` language host and updates the bundled Pulumi language hosts to `3.234.0` by bumping the shared `pulumi` source.

This updates the core Pulumi packages that are built from the `pulumi/pulumi` monorepo:
- `pulumi`
- `pulumi-go`
- `pulumi-nodejs`
- `pulumi-python`
- `pulumi-bun` (new)

`pulumi-bun` is the Bun language host shim from:
https://github.com/pulumi/pulumi/tree/v3.234.0/sdk/nodejs/cmd/pulumi-language-bun

It is packaged alongside `pulumi-nodejs` so the Bun shim can find `pulumi-language-nodejs` at runtime.

Upstream layout changes in newer Pulumi releases also removed the old `pulumi-analyzer-policy` helper scripts from `sdk/nodejs/dist` and `sdk/python/dist`, so the packaging was adjusted accordingly.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516851
base-commit: 1474a8ff4c329aedae830ef5214b06789a0e1f5f
