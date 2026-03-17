From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] metals: add metals-mcp binary for MCP server support
Date: Tue, 17 Mar 2026 14:28:13 +0000
Message-ID: <500736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500736
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR (close https://github.com/NixOS/nixpkgs/issues/501302) updates the `metals` package definition to include support for the `metals-mcp` component, allowing users to run both the standard Metals server and the Metals MCP tool from the package. The changes ensure that dependencies and executable wrappers are set up for both tools.

Dependency updates:

* Added `org.scalameta:metals-mcp_2.13` to the dependency fetch command, ensuring the MCP tool's JAR is included alongside Metals.
* Updated the `outputHash` to match the new set of dependencies.

Executable additions:

* Added a wrapper script for running `metals-mcp` via `scala.meta.metals.McpMain`, similar to the existing Metals wrapper.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500736
base-commit: 8d12ecb291b5efe099e4d0f685fb266956a15b11
