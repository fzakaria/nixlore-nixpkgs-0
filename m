From: "clay53" <clay53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mongodb-mcp-server: init at 1.14.0
Date: Fri, 24 Jul 2026 18:38:26 +0000
Message-ID: <545338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545338
X-GitHub-Login: clay53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added myself to the maintainer list and added a new package: [mongodb-mcp-server](https://github.com/mongodb-js/mongodb-mcp-server). The MCP server gives an AI agent tools for interacting with a MongoDB server. At the company I'm working at, we plan on using it for debugging problems. Packaging it with nix makes it easier for us to automatically install it on our developer's machines.

Currently, I have not configured the build to install optional dependencies that depend on external binaries. You can see which are not excluded in follow installPhase log:
```
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/macos-export-certificate-and-key@2.0.1/node_modules/macos-export-certificate-and-key: Running install script...
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/os-dns-native@2.0.1/node_modules/os-dns-native: Running install script...
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/cpu-features@0.0.10/node_modules/cpu-features: Running install script...
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/kerberos@7.0.0/node_modules/kerberos: Running install script...
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/mongodb-client-encryption@7.0.0/node_modules/mongodb-client-encryption: Running install script...
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/macos-export-certificate-and-key@2.0.1/node_modules/macos-export-certificate-and-key: Running install script, failed in 2s (skipped as optional)
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/os-dns-native@2.0.1/node_modules/os-dns-native: Running install script, failed in 2s (skipped as optional)
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/mongodb-client-encryption@7.0.0/node_modules/mongodb-client-encryption: Running install script, failed in 2.3s (skipped as optional)
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/kerberos@7.0.0/node_modules/kerberos: Running install script, failed in 2.3s (skipped as optional)
../../../../../store/vy9mxqkipb8dq6calcwyhbnh9h7gzn2x-mongodb-mcp-server-1.14.0/lib/mongodb-mcp-server/node_modules/.pnpm/cpu-features@0.0.10/node_modules/cpu-features: Running install script, failed in 4.5s (skipped as optional)
```
The tools exposed by the MCP server seem to work: [cursor_mongodb_mcp_tools_testing.md](https://github.com/user-attachments/files/30358129/cursor_mongodb_mcp_tools_testing.md)

Regarding use of an LLM in this contribution, I have manually reviewed all of its output and made many manual changes. To the best of my knowledge and research, the submitted code is correct and not unnecessarily complicated.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545338
base-commit: 799f04153869338c1ddaf660f611e1acf8d36918
