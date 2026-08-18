From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lark-cli: 1.0.58 -> 1.0.88, build API registry from the official release binary
Date: Tue, 18 Aug 2026 18:04:33 +0000
Message-ID: <554000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554000
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Supersedes #553983 (same version bump, plus a reproducible source for the API registry).

### 1. `lark-cli: 1.0.58 -> 1.0.88`

Version bump with refreshed `src`/`vendorHash`.

### 2. `lark-cli: extract API registry from official release binary`

`lark-cli` embeds a registry of Open Platform APIs (`internal/registry/meta_data.json`) at build time. Upstream generates it on every build from a live endpoint (`scripts/fetch_meta.py`, `https://open.feishu.cn/api/tools/open/api_definition?protocol=meta`), and this package previously did the same via `fetchurl`.

That endpoint cannot serve reproducible builds (all verified against the live endpoint):

- it returns a continuously updated document: at least five distinct versions since June (via Wayback Machine snapshots of 2026-06-26, 2026-07-01, 2026-08-11 and today: 14/77/237 -> 15/81/247 services/resources/methods);
- the `data_version` parameter is only an exact-match conditional against a constant `\"1.0.0\"` that is never bumped: passing `data_version=1.0.0` returns an empty \"not modified\" body, any other value returns the current full document;
- `client_version` is ignored (`v1.0.58` and `v1.0.88` URLs return byte-identical data);
- there is no ETag, Last-Modified, or historical access.

Consequences:

- rebuilding the same git tag at a different date embeds different data — official upstream builds are themselves not reproducible this way;
- hash-pinning the URL breaks as soon as the endpoint drifts, and past nixpkgs revisions become unbuildable because the bytes behind the URL are gone forever. This already happened: the hash pinned when the package was added (1.0.58) can no longer be fetched from the endpoint or from `cache.nixos.org`, so current master cannot build `lark-cli.metaData` from source.

Instead, this PR extracts the registry from the official release binary of the exact packaged version. Upstream embeds the registry each release was built with into the binary (`build.sh` runs `fetch_meta.py` before `go build`; `internal/registry/loader_embedded.go` `go:embed`s the file), and release artifacts are immutable per version and checksummed upstream (`checksums.txt`, npm `dist.integrity`). This is byte-exact, version-faithful (building 1.0.x yields the registry the official 1.0.x binary ships with), and reproducible for old revisions.

`extract-meta.py` locates the embedded document without depending on its key order (1.0.58 and 1.0.88 already differ): `json.dump(..., indent=2)` indents nested objects deeper, so every top-level pretty-printed `{` in the binary is a candidate, and the only one that parses as JSON with a non-empty `services` list is the registry. The binary is never executed, so the linux-amd64 tarball works as the source on every platform. Extraction was verified byte-identical against the registry embedded in the official 1.0.88 and 1.0.58 binaries, and against a synthetic binary with a shuffled key order; if upstream changes how the registry is embedded, extraction fails loudly instead of producing stale data.

An upstream issue asking for a versioned distribution channel for this data (bump `data.version` and/or ship `meta_data.json` in releases) is being filed separately.

### AI assistance disclosure

Per the [automation/AI policy]: the investigation that located the problem (probing the `api_definition` endpoint's versioning behavior, comparing archived snapshots, and discovering that the registry is recoverable from the release binaries) as well as the initial implementation of `extract-meta.py` were carried out with AI assistance. All findings were independently re-verified, and the resulting package was built and tested locally as described below.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`. (`passthru.tests.version`, passing: `lark-cli version v1.0.88`)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and \"core\" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (`lark-cli --version`, `lark-cli --help`)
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
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554000
base-commit: 6244d8eb270caf94f226dc142e7d3d8141797304
