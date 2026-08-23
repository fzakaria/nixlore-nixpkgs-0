From: "sofiaritz" <sofiaritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fastly: Failure to build compute functions in Rust
Date: Sun, 23 Aug 2026 22:36:43 +0000
Message-ID: <555879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555879
X-GitHub-Login: sofiaritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When building a Fastly Compute project with `fastly compute build --verbose`, it fails with the following error: `ERROR: the default build in .fastly/config.toml should produce a wasm32-wasip1 binary, but was instead set to produce a wasm32-wasi binary.`

### Steps to reproduce

1. Create a Rust-based Fastly compute function (see https://www.fastly.com/documentation/guides/compute/getting-started-with-compute/)
2. Run `fastly compute build` and/or `fastly compute build --verbose`.
3. The command will fail with the aforementioned error.

### Expected behaviour

The build completes successfully (as long as the Rust code is correct :)

### Screenshots

_No response_

### Relevant log output
```console
$ fastly compute build --verbose
Fastly API endpoint: https://api.fastly.com

✓ Verifying fastly.toml

INFO: Failed to lookup wasm-tools binary in user $PATH. We'll attempt to locate it inside a Fastly CLI
managed directory.

INFO: wasm-tools is installed but the CLI config (`fastly config`) shows the TTL, checking for a newer
version, hasn't expired.

✓ Identifying package name
✓ Identifying toolchain

INFO: Creating ./bin directory (for Wasm binary)

Command output for 'cargo locate-project --quiet': {"root":"/home/<user>/<project>/Cargo.toml"}

INFO: The Fastly CLI requires a Rust version '>= 1.56.1'.


A new version of the Fastly CLI is available.
Current version: 15.3.1
Latest version: 16.0.0

Note: Please review the release notes for the major version(s) listed below before upgrading.
Version 16.0.0: https://github.com/fastly/cli/releases/tag/v16.0.0
Run `fastly update` to get the latest version.


ERROR: the default build in .fastly/config.toml should produce a wasm32-wasip1 binary, but was instead set to produce a wasm32-wasi binary.

If you believe this error is the result of a bug, please file an issue: https://github.com/fastly/cli/issues/new?labels=bug&template=bug_report.md
```
### Additional context

I have the feeling that the issue is that the current [`cli-config`](https://github.com/NixOS/nixpkgs/blob/a9e6d84f9c2f9012f5fe7d964a7851352300e61a/pkgs/by-name/fa/fastly/package.nix#L58) defines `languages.rust` like the following:
```toml
[language.rust]
toolchain_constraint = ">= 1.56.1"
wasm_wasi_target = "wasm32-wasi"
```
[Rust renamed `wasm32-wasi` to `wasm32-wasip1` in ~Mar'24](https://blog.rust-lang.org/2024/04/09/updates-to-rusts-wasi-targets/). Some [changes had to be done in Fastly CLI](https://github.com/fastly/cli/issues/1317) to fix this issue, and this involved [updating the config](https://github.com/fastly/cli/pull/1382/changes).

This is my first time using the Fastly CLI and I haven't done anything WASM or Rust in a long while, so I may be completely wrong, but I hope this helps and that this bug report is adequate :)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11pre1057639.0ae2bc1419c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixpkgs"`
 - nixpkgs: `/nix/store/fpzdcg9ppmyj7fskii0il66951clj5gv-nixos/nixos`

### Notify maintainers

@ereslibre

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555879
