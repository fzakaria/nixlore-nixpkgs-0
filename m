From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] aliyun-cli: 3.4.11 -> 3.5.1
Date: Thu, 01 Oct 2026 07:47:05 +0000
Message-ID: <568922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568922
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #562361.

Updates `aliyun-cli` to 3.5.1 and makes it usable again: 3.5.0 moved the OpenAPI metadata into a new `bundledmeta` package with two build modes, and a plain build produces a binary that panics on every invocation.

### Why the plain update could not be merged

Upstream 3.5.0 split metadata loading into:

- the default ("dev") build (`//go:build !aliyun_cli_packed_meta`), which reads `$ALIYUN_CLI_META_DIR` or `./aliyun-openapi-meta` at runtime, and
- the release build (`-tags aliyun_cli_packed_meta`), which embeds a `bundledmeta/.generated/canonical.pack` produced by `go generate ./bundledmeta`.

The `Makefile` and `.github/workflows/release.yml` always run `go generate ./bundledmeta` and build with that tag. Building without them gives:
```
$ aliyun version
panic: read json from products.json failed
    meta.LoadRepository()   meta/repository.go:57
    openapi.NewLibrary()    openapi/library.go:47
    openapi.NewCommando()   openapi/commando.go:95
    main.newRootCommand()   main/main.go:176
    main.Main()             main/main.go:112
exit 2
```
`newRootCommand` runs unconditionally, so even `--version`/`--help` panic. 3.4.11 was fine because the metadata was embedded via `//go:embed` in the `aliyun-openapi-meta` submodule, which 3.5.0 removed.

### What this does

- Builds the way upstream releases do: `GOOS= GOARCH= go generate ./bundledmeta` plus `tags = [ "aliyun_cli_packed_meta" ]`.
- Adds a `versionCheckHook` install check (`$out/bin/aliyun --version`, run from a clean cwd with an empty environment) so a runtime regression like this fails the build instead of shipping silently. `writableTmpDirAsHomeHook` + `versionCheckKeepEnvironment = [ "HOME" ]` are needed because the CLI creates `$HOME/.aliyun` on every run.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

_Reviewed with assistance from an AI agent (OpenCode / DeepSeek V4.1 Flash); the build and runtime checks above were run locally._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568922
base-commit: 2edbf2c9ff5f2dbf2751cae2a7961823c26e49d6
