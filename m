From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] whatweb: 0.5.5 -> 0.6.2, fix build issues
Date: Tue, 02 Sep 2025 19:29:14 +0000
Message-ID: <439695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439695
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the packaging for the `whatweb` Ruby application, adding support for optional MongoDB and character set detection features, updating dependencies, and improving the package metadata. The changes make the package more flexible and up-to-date, allowing users to customize builds with additional capabilities.

**Feature additions and configuration:**

* Added `withMongo` and `withRchardet` options to `package.nix`, enabling conditional inclusion of MongoDB and character set detection support. The package now selects the appropriate `Gemfile`, lockfile, and gemset based on these options.
* Updated the wrapper script to set `GEM_PATH` and `RUBYOPT`, and switched to `ruby_3_4` for improved compatibility and reduced warnings.

**Dependency updates and restructuring:**

* Updated gem versions in `gemset.nix` and added new gemsets for MongoDB (`gemset.mongo.nix`) and character set detection (`gemset.rchardet.nix`). This ensures the correct dependencies are installed for each build configuration.
* Split and updated `Gemfile` variants to support optional features, including new `Gemfile.mongo` and `Gemfile.rchardet` files.

| Whatweb 0.5.5                                                                                                            | Whatweb 0.6.2                                                                                                            |
| ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------ |
| https://github.com/user-attachments/assets/b4ba6d5e-34a6-43b1-b90b-dd2159e85d6b | https://github.com/user-attachments/assets/969d1758-f01e-4ee3-961d-b981511d29d3 |

**Metadata and documentation improvements:**

* Enhanced the package metadata with a more detailed description and conditional notes about MongoDB and character set detection support, helping users understand feature impacts.

**Version and source updates:**

* Bumped the package version to `0.6.2` and updated the source hash to match the new release.

**File restructuring:**

* Renamed `gemset.nix` to `gems/gemset.nix` and moved all gem-related files into a dedicated `gems` directory for better organization.

These changes collectively improve the flexibility, maintainability, and usability of the `whatweb` package.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439695
base-commit: ece4d0c5b4a4fcc380b11e684e189d844e601bcf
