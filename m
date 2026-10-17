From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] windmill: 1.601.1 -> 1.839.0
Date: Sat, 17 Oct 2026 19:11:10 +0000
Message-ID: <575365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575365
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/windmill-labs/windmill/blob/v1.839.0/CHANGELOG.md

Releases before 1.783.0 have CVE-2026-29059, an unauthenticated path traversal in `/api/w/{workspace}/jobs_u/get_log_file/{filename}`. This update gets the fix.

Changes to the recipe:

- Regenerate the patches for the new source.
- Remove `rust_executor.patch`. Upstream now has a default value when `HOME` is not set.
- Remove the `loki` feature, because upstream removed it.
- Use the `simdutf` archive of `librusty_v8`, because the `deno` crates enable the `simdutf` feature of `v8`. `update-librusty.sh` gets this archive.
- Remove the `mold` linker flag of upstream, because `mold` is not in the build environment.
- Set `auditable = false`, because `cargo-auditable` gives the features of `windmill` to all workspace members, and `windmill-mcp` refuses `oauth2`.
- Set `OPENSSL_NO_VENDOR`. The `ssl-vendored` feature of `rdkafka` enables the `vendored` feature of `openssl-sys`, so without this setting the binary contains its own copy of OpenSSL (3.6.3 in this release). With this setting, the binary links to the `openssl` of nixpkgs.
- Use response files in the cc and ld wrappers, because the link of the `windmill` binary has too many arguments for one `exec`.

The binary still contains its own copies of curl (8.22.0, from `curl-sys` with `curl-static`) and librdkafka (2.12.1, from `rdkafka-sys` with `cmake-build`), as in 1.601.1.

Tests: `windmill version` gives `v1.839.0`. `nixosTests.windmill` (`passthru.tests`) passes on x86_64-linux. I did not build on aarch64-linux and I did not run `nixpkgs-review`.

Patch and description drafted up by Claude, and reviewed by me.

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_017suXJrdCohj4k1zNZaRkEg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575365
base-commit: cd8722a35e85a4aae61ef17e21003a0dd85247d1
