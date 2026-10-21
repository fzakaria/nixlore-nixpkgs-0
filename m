From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dprint: use system CA by default
Date: Wed, 21 Oct 2026 17:45:06 +0000
Message-ID: <576933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576933
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Part of https://github.com/NixOS/nixpkgs/issues/576544

Upstream already updated `webpki-roots` in https://github.com/dprint/dprint/pull/1374.
nixpkgs-update will bump the version soon, according to https://nixpkgs-update-logs.nixos.org/~supervisor/queue.html.

This PR sets `DPRINT_TLS_CA_STORE=system` by default to reduce the risk of similar issues in the future.
```console
# Before
> DPRINT_CACHE_DIR=$(mktemp -d) SSL_CERT_FILE=/dev/null dprint output-file-paths --config-discovery=false --plugins 'https://github.com/dprint/dprint-plugin-markdown/releases/download/0.27.1/plugin.wasm'
(no error)

# After
> DPRINT_CACHE_DIR=$(mktemp -d) SSL_CERT_FILE=/dev/null ./result/bin/dprint output-file-paths --config-discovery=false --plugins 'https://github.com/dprint/dprint-plugin-markdown/releases/download/0.27.1/plugin.wasm'
Error resolving plugin https://github.com/dprint/dprint-plugin-markdown/releases/download/0.27.1/plugin.wasm: Error downloading https://github.com/dprint/dprint-plugin-markdown/releases/download/0.27.1/plugin.wasm - Could not connect to github.com: invalid peer certificate: UnknownIssuer.

> DPRINT_CACHE_DIR=$(mktemp -d) SSL_CERT_FILE=/dev/null DPRINT_TLS_CA_STORE='mozilla' ./result/bin/dprint output-file-paths --config-discovery=false --plugins 'https://github.com/dprint/dprint-plugin-markdown/releases/download/0.27.1/plugin.wasm'
(no error)
```
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576933
base-commit: d14351124581c7392395d98d04a5253df8b6e52d
