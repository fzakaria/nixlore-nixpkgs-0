From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] various: move aliases to aliases.nix #1
Date: Sun, 05 Jul 2026 19:16:00 +0000
Message-ID: <538754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538754
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the package aliasing in `pkgs/top-level/aliases.nix` by moving several package aliases from `all-packages.nix` to `aliases.nix`. This centralizes alias management and improves maintainability. The changes affect a range of developer tools and system utilities, especially within the .NET ecosystem and Elastic Beats stack, as well as a few other commonly used packages.

**Key changes:**

**.NET ecosystem aliases:**
* Added aliases for various .NET SDK, runtime, and ASP.NET Core versions (e.g., `dotnet-sdk_6`, `dotnet-runtime_8`, `dotnet-aspnetcore_11`, etc.) in `aliases.nix`, all pointing to their respective `dotnetCorePackages` entries. This removes their definitions from `all-packages.nix` and consolidates them in the alias map. (`[[1]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R673-R693)`, `[[2]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L395-L419)`)

**Elastic Beats stack aliases:**
* Added aliases for `auditbeat`, `filebeat`, `heartbeat`, `metricbeat`, and `packetbeat`, each redirected to their version 7 counterparts (e.g., `auditbeat7`) in `aliases.nix`. These were also removed from `all-packages.nix`. (`[[1]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R346)`, `[[2]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R792)`, `[[3]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R1040)`, `[[4]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R1534)`, `[[5]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R1780)`, `[[6]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1428-L1433)`)

**Developer tool aliases:**
* Moved aliases for tools like `ammonite`, `androidsdk`, `git-autofixup`, `github-cli`, `gitRepo`, and `winbox` from `all-packages.nix` to `aliases.nix`, ensuring all such mappings are now handled consistently. (`[[1]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R291)`, `[[2]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R300)`, `[[3]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R935-R939)`, `[[4]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R2407)`, `[[5]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1259)`, `[[6]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1403-L1404)`, `[[7]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1111-L1112)`, `[[8]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1087-L1088)`, `[[9]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1101-L1102)`, `[[10]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1040-L1041)`)

**Other package alias updates:**
* Added or updated aliases for `mysql-shell` and `octodns-providers`, moving them from `all-packages.nix` to `aliases.nix`. (`[[1]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R1602)`, `[[2]](diffhunk://#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R1722)`, `[[3]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L484-L485)`, `[[4]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L370-L371)`)

**Cleanup and consistency:**
* Removed the now-redundant alias definitions from `all-packages.nix` to prevent duplication and ensure all aliases are managed in one place. (`[[1]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L395-L419)`, `[[2]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L484-L485)`, `[[3]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1040-L1041)`, `[[4]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1087-L1088)`, `[[5]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1101-L1102)`, `[[6]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1111-L1112)`, `[[7]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1259)`, `[[8]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1403-L1404)`, `[[9]](diffhunk://#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L1428-L1433)`)

This refactor improves the maintainability of the package set by ensuring all aliases are defined in a single location.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/538754
base-commit: 4a18a3f445f488881474c5ad7865cbc8595416c3
