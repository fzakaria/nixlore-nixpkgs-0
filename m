From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] profilarr, profilarr-parser: init at 2.3.1
Date: Tue, 03 Nov 2026 00:01:45 +0000
Message-ID: <582478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582478
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Profilarr](https://github.com/Dictionarry-Hub/profilarr) manages quality profiles and custom formats for Radarr and Sonarr. `profilarr-parser` is its optional .NET release-title and custom-format parser service, which Profilarr reaches through `PARSER_HOST`/`PARSER_PORT`.

## Build approach

Profilarr 2 is a Deno 2 and Vite application compiled with `deno compile`. Nixpkgs has no Deno dependency fetcher yet (#453904 `fetchDenoDeps: init` is open; #407434 `buildDenoPackage` was reverted in #417591), so the dependencies come from a hash-pinned fixed-output derivation in `passthru.dependencies`:

- `deno install --frozen --node-modules-dir=none` fills only Deno's download cache from upstream's `deno.lock` merged with `adapter-lock.json`; the package build creates `node_modules` from it offline. Keeping `node_modules` out of the fixed output matters: Deno hardlinks cache files into it and marks bin targets executable, so cached file modes otherwise depend on install order. Upstream's lock omits the JSR modules the server adapter imports (`@std/http`, `@std/path`), so a frozen install fails without them. The recipe comment says how to regenerate the overlay.
- `normalize-deno-cache.py` strips timestamps and volatile headers from the Deno cache and prunes registry manifests to the locked versions. `nix-build --check -A profilarr.dependencies` rebuilds it to the same hash.
- The cache contains deno-bcrypt's prebuilt native plugin (`libdeno_bcrypt-X64.so`, felix-schindler/deno-bcrypt v2.1.0), which the package ships, so `meta.sourceProvenance` lists `binaryNativeCode` next to `fromSource`.
- The package is `x86_64-linux` only because the npm platform packages and the bcrypt plugin in that cache are platform-specific.

I would move it to `fetchDenoDeps` once that lands.

The parser installs as `profilarr-parser` instead of upstream's generic `Parser`. Upstream targets `net8.0`, so it builds with .NET 8, whose support ends on 2026-11-10; I kept upstream's target rather than retargeting it here.

## Testing

- Built both on x86_64-linux; `nix-build --check -A profilarr.dependencies` reproduces the dependency hash.
- Started both: Profilarr reports v2.3.1, applies its database migrations and answers on its port (redirect to login); the parser answers `GET /health` with 200.
- An equivalent recipe runs Profilarr 2.3.1 with the parser on my x86_64-linux server.
- `ci/nixpkgs-vet.sh master` passes.

I packaged this with oh-my-pi (Claude Opus 5.5 orchestrating GPT-6.1), which also ran the builds and smoke tests above. It stays a draft until I've reviewed the recipes and tested them myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582478
base-commit: f25a4902f27bbe2f682041fc4846f6200b2a2f0e
