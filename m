From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] various: migrate firefox variants to by-name
Date: Sat, 04 Jul 2026 23:44:49 +0000
Message-ID: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and refactors the Firefox package definitions in Nixpkgs, moving them to the new `pkgs/by-name/fi/` directory structure and improving code sharing and maintainability. The main Firefox variants (regular, ESR, beta, devedition, and binary builds) now share a common base package and update script logic, reducing duplication and making future updates easier.

Key changes include:

**Refactoring and Code Sharing:**
* Extracted the core Firefox package definition into a new `firefox-unwrapped` base package at `pkgs/by-name/fi/firefox-unwrapped/package.nix`, which now holds the main build logic and update script. Other variants (beta, ESR, devedition, bin) now reference this base for shared functionality.
* The update script logic is now provided via a `passthru.updateScriptModule` attribute in the base package, allowing all variants to safely call the same update machinery and avoid code duplication. [[1]](diffhunk://#diff-49f341ee31b6364e1843460cf3d760f4589ade0188a55ccca838ce2f89f63d52R1-R52) [[2]](diffhunk://#diff-eae14c7c4cbc5de31368ba81a4d0557be14be4fba89eef9ab1e52b07cd922038R35-R41) [[3]](diffhunk://#diff-9f5654bfa0db6f2fec2bc6c029e4e2dcef8563ed311aae956c1ed0449802f927L35-R37) [[4]](diffhunk://#diff-eca7b74880bbda1ce166bb1a85565d0211123ce9bfc3693bc3d9e6121d73f35eL50-R53) [[5]](diffhunk://#diff-9e0489d1d8df8d05d6a3a8c01cc61fade2bbb300ad82997b32d280c699f34ad9L141-R145)

**Directory and File Structure Changes:**
* Moved all Firefox-related package definitions from `pkgs/applications/networking/browsers/firefox/` and `pkgs/applications/networking/browsers/firefox-bin/` to the new `pkgs/by-name/fi/` directory structure, renaming files for consistency (e.g., `firefox-beta.nix` → `firefox-beta-unwrapped/package.nix`). [[1]](diffhunk://#diff-eae14c7c4cbc5de31368ba81a4d0557be14be4fba89eef9ab1e52b07cd922038R8-R16) [[2]](diffhunk://#diff-9e0489d1d8df8d05d6a3a8c01cc61fade2bbb300ad82997b32d280c699f34ad9L17) [[3]](diffhunk://#diff-eca7b74880bbda1ce166bb1a85565d0211123ce9bfc3693bc3d9e6121d73f35eR8) [[4]](diffhunk://#diff-9f5654bfa0db6f2fec2bc6c029e4e2dcef8563ed311aae956c1ed0449802f927R8)
* Added new wrapper packages for each variant (e.g., `firefox-beta`, `firefox-esr`, `firefox-devedition`, etc.) that use a common `wrapFirefox` function to produce the final user-facing package. [[1]](diffhunk://#diff-7f44def64ba674ade6f6ae314d6aa9e28f474fb365c1aa12b1374c5631166529R1-R6) [[2]](diffhunk://#diff-b8718eb220a1c3825f925fe9d54f74d1eab4d298f885b22f5abbfe35d1470570R1-R6) [[3]](diffhunk://#diff-ff86af469e6f0507946741ac8d1dd4af853196362af3cdc45ee1d66a0f949da9R1-R6) [[4]](diffhunk://#diff-8148743ad18ba3435ac6182113f2f27a1deebede9c92e880d2558217bb6b0896R1-R10) [[5]](diffhunk://#diff-a5d8f574b458367de1b6300d1140f4f0edf3f0cbf0efb1a4bcb234d0c9acaf8fR1-R8) [[6]](diffhunk://#diff-3cc9cb9df89f92c3c4f8b4a65f948e5d080f2d29822128b7d3df177a9653648eR1-R6) [[7]](diffhunk://#diff-892961af8be49a6efa2292a210e6120eebdda23aa11e8e2220efcfaa7ab774e4R1-R8) [[8]](diffhunk://#diff-1a6042700866f4dfe46b9d79ef97bc7e861d557430758f3a800d198c3edf5cf2R1-R14)

**Ownership and Metadata:**
* Updated the `ci/OWNERS` file to reflect the new package paths under `pkgs/by-name/fi/`, assigning ownership to the appropriate maintainer.

These changes collectively improve maintainability, reduce code duplication, and prepare the Firefox packages for future enhancements.

**References:**
- [[1]](diffhunk://#diff-49f341ee31b6364e1843460cf3d760f4589ade0188a55ccca838ce2f89f63d52R1-R52) [[2]](diffhunk://#diff-eae14c7c4cbc5de31368ba81a4d0557be14be4fba89eef9ab1e52b07cd922038R35-R41) [[3]](diffhunk://#diff-9f5654bfa0db6f2fec2bc6c029e4e2dcef8563ed311aae956c1ed0449802f927L35-R37) [[4]](diffhunk://#diff-eca7b74880bbda1ce166bb1a85565d0211123ce9bfc3693bc3d9e6121d73f35eL50-R53) [[5]](diffhunk://#diff-9e0489d1d8df8d05d6a3a8c01cc61fade2bbb300ad82997b32d280c699f34ad9L141-R145) [[6]](diffhunk://#diff-eae14c7c4cbc5de31368ba81a4d0557be14be4fba89eef9ab1e52b07cd922038R8-R16) [[7]](diffhunk://#diff-9e0489d1d8df8d05d6a3a8c01cc61fade2bbb300ad82997b32d280c699f34ad9L17) [[8]](diffhunk://#diff-eca7b74880bbda1ce166bb1a85565d0211123ce9bfc3693bc3d9e6121d73f35eR8) [[9]](diffhunk://#diff-9f5654bfa0db6f2fec2bc6c029e4e2dcef8563ed311aae956c1ed0449802f927R8) [[10]](diffhunk://#diff-7f44def64ba674ade6f6ae314d6aa9e28f474fb365c1aa12b1374c5631166529R1-R6) [[11]](diffhunk://#diff-b8718eb220a1c3825f925fe9d54f74d1eab4d298f885b22f5abbfe35d1470570R1-R6) [[12]](diffhunk://#diff-ff86af469e6f0507946741ac8d1dd4af853196362af3cdc45ee1d66a0f949da9R1-R6) [[13]](diffhunk://#diff-8148743ad18ba3435ac6182113f2f27a1deebede9c92e880d2558217bb6b0896R1-R10) [[14]](diffhunk://#diff-a5d8f574b458367de1b6300d1140f4f0edf3f0cbf0efb1a4bcb234d0c9acaf8fR1-R8) [[15]](diffhunk://#diff-3cc9cb9df89f92c3c4f8b4a65f948e5d080f2d29822128b7d3df177a9653648eR1-R6) [[16]](diffhunk://#diff-892961af8be49a6efa2292a210e6120eebdda23aa11e8e2220efcfaa7ab774e4R1-R8) [[17]](diffhunk://#diff-1a6042700866f4dfe46b9d79ef97bc7e861d557430758f3a800d198c3edf5cf2R1-R14) [[18]](diffhunk://#diff-6621e412d89998db276aa3d18c750e5639e1ae07da243ae49d9d08eae401faaaL241-R241)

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
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538533
base-commit: 44ed4649e08b6b5f3a9315b7154f38a251552dba
