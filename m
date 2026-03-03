From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Tue, 03 Mar 2026 15:50:18 +0000
Message-ID: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3853173743
Including all tree-sitter grammars in `HELIX_DEFAULT_RUNTIME` results in a significantly larger closure size.

helix with all tree-sitter
```
nix path-info --recursive --size --closure-size --human-readable  /nix/store/5mjqlmn85xg4nx7h6lqw7ijqlscivf5z-helix-25.07.1/
...
/nix/store/02sxvk1wq91d6dp0ab2wxgiw9aii8i21-helix-grammars    	 194.6 MiB	 246.6 MiB
/nix/store/xa2rpgigwihhn31l95mcv7kx8bwrs5yp-helix-runtime     	   1.6 MiB	 248.2 MiB
/nix/store/5mjqlmn85xg4nx7h6lqw7ijqlscivf5z-helix-25.07.1     	  28.5 MiB	 276.7 MiB

```
helix-unwrapped with no tree-sitter
```
nix path-info --recursive --size --closure-size --human-readable /nix/store/ja0ypg7y88bgw8yvqqi9ci49gs78b3dq-helix-25.07.1
...
/nix/store/i6rdgbkq5avlc67f498d70xxyggfm5hc-helix-runtime     	   1.6 MiB	   1.6 MiB
/nix/store/ja0ypg7y88bgw8yvqqi9ci49gs78b3dq-helix-25.07.1     	  28.5 MiB	  82.1 MiB
```
This PR initializes `helix-unwrapped`. It is  valuable for users who use Helix purely as a terminal text editor and do not require the full set of tree-sitter grammars.

Current:
`helix`: full tree sitter grammars and queries

After this PR:
`helix-unwrapped`: no tree sitter grammars and no queries
`helix`: full tree sitter grammars and queries
~~`helix.override{ grammars = [ "nix" "bash" ];}` : include only the tree-sitter grammars user wants and all queries~~

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/496253
base-commit: 147eb7e2151ecd98324d12c9cb56c0efef4dbf83
