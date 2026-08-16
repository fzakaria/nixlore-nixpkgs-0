From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] various: switch appimageTools.wrapType2 to finalAttrs #1
Date: Sun, 16 Aug 2026 16:56:03 +0000
Message-ID: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors multiple Nix package definitions for AppImage-based applications to use a more modern and consistent pattern with `appimageTools.wrapType2`. The main focus is on improving maintainability and reducing code duplication by eliminating manual extraction of AppImage contents and standardizing the use of `finalAttrs`. No functional changes to the packaged applications are intended.

Key changes by theme:

**Migration to `appimageTools.wrapType2` and `finalAttrs`:**
* Refactored all affected packages to use `appimageTools.wrapType2 (finalAttrs: { ... })` instead of the previous `let ... in appimageTools.wrapType2 { ... }` pattern, removing manual extraction (`appimageTools.extract`) and direct attribute passing (`inherit pname version src`). This brings consistency and leverages the more robust attribute set provided by `finalAttrs`. [[1]](diffhunk://#diff-2282dd71e981c4d8ae0b455d9bdbd3816522bf7efa32c79860d4bace0856d8deL8-R26) [[2]](diffhunk://#diff-d6d1bd9ca7e87b8babe91ad60c37cd353d380d2e21ebc2d85ed5608f2bf76cffL8-R22) [[3]](diffhunk://#diff-8b382cd33cd86e337c55a8ab0ecf102a14e0cf99dbf1be0ff7aab91bbb7aa3d4L6-R7) [[4]](diffhunk://#diff-df2afd4dcbc46f64747fee8685d575c98d88e6719baf9ea950495201f17b12cfL8-L36) [[5]](diffhunk://#diff-e625e8a8a3064459943959084e0c378e86360ba4188858bd11363722075c95fbL7-R19) [[6]](diffhunk://#diff-edf871fe4d22fd41fdbaed06517b94be110bb65ad84625ceebdd9846ee6e4dd7L3-R19) [[7]](diffhunk://#diff-4cf5a7e5eca240bfe78f85d47d40877b757501c91432963492613f77d4c974a6L7-R23) [[8]](diffhunk://#diff-b9c1ac2e1e9d721c230f6fa954afee6944a85739f8639cf869110867f4160bbaL7-R21) [[9]](diffhunk://#diff-c14b1b5fe0f4cf325df763f6000397571d6346b89ff9f96e07d6a46844613356L7-R26) [[10]](diffhunk://#diff-905beab46f6d65cf5754451b2d520dab9599596470e344e74a6d6540aa4641baL7-R22) [[11]](diffhunk://#diff-8f904ff150fac950788fc8bcc2c75c00d6e40729c22ab38a2ad6006f1cdd8af8R29-R48)

**Standardization of variable usage:**
* Updated all references to `version`, `pname`, and extracted contents to use `finalAttrs.version`, `finalAttrs.contents`, etc., ensuring that all dynamic attributes are consistently sourced from the final attribute set. [[1]](diffhunk://#diff-2282dd71e981c4d8ae0b455d9bdbd3816522bf7efa32c79860d4bace0856d8deL8-R26) [[2]](diffhunk://#diff-d6d1bd9ca7e87b8babe91ad60c37cd353d380d2e21ebc2d85ed5608f2bf76cffL8-R22) [[3]](diffhunk://#diff-8b382cd33cd86e337c55a8ab0ecf102a14e0cf99dbf1be0ff7aab91bbb7aa3d4L19-R25) [[4]](diffhunk://#diff-df2afd4dcbc46f64747fee8685d575c98d88e6719baf9ea950495201f17b12cfL53-R50) [[5]](diffhunk://#diff-e625e8a8a3064459943959084e0c378e86360ba4188858bd11363722075c95fbL7-R19) [[6]](diffhunk://#diff-edf871fe4d22fd41fdbaed06517b94be110bb65ad84625ceebdd9846ee6e4dd7L3-R19) [[7]](diffhunk://#diff-4cf5a7e5eca240bfe78f85d47d40877b757501c91432963492613f77d4c974a6L7-R23) [[8]](diffhunk://#diff-b9c1ac2e1e9d721c230f6fa954afee6944a85739f8639cf869110867f4160bbaL7-R21) [[9]](diffhunk://#diff-c14b1b5fe0f4cf325df763f6000397571d6346b89ff9f96e07d6a46844613356L7-R26) [[10]](diffhunk://#diff-905beab46f6d65cf5754451b2d520dab9599596470e344e74a6d6540aa4641baL7-R22) [[11]](diffhunk://#diff-8f904ff150fac950788fc8bcc2c75c00d6e40729c22ab38a2ad6006f1cdd8af8R29-R48)

**Simplification and modernization of desktop integration:**
* Replaced manual desktop item creation and icon installation to use the new pattern, updating paths and commands to use `finalAttrs.contents` and ensuring all substitutions and file operations are robust (e.g., using `--replace-fail`). [[1]](diffhunk://#diff-2282dd71e981c4d8ae0b455d9bdbd3816522bf7efa32c79860d4bace0856d8deL8-R26) [[2]](diffhunk://#diff-d6d1bd9ca7e87b8babe91ad60c37cd353d380d2e21ebc2d85ed5608f2bf76cffL8-R22) [[3]](diffhunk://#diff-8b382cd33cd86e337c55a8ab0ecf102a14e0cf99dbf1be0ff7aab91bbb7aa3d4L19-R25) [[4]](diffhunk://#diff-df2afd4dcbc46f64747fee8685d575c98d88e6719baf9ea950495201f17b12cfL53-R50) [[5]](diffhunk://#diff-e625e8a8a3064459943959084e0c378e86360ba4188858bd11363722075c95fbL7-R19) [[6]](diffhunk://#diff-edf871fe4d22fd41fdbaed06517b94be110bb65ad84625ceebdd9846ee6e4dd7L3-R19) [[7]](diffhunk://#diff-4cf5a7e5eca240bfe78f85d47d40877b757501c91432963492613f77d4c974a6L7-R23) [[8]](diffhunk://#diff-b9c1ac2e1e9d721c230f6fa954afee6944a85739f8639cf869110867f4160bbaL7-R21) [[9]](diffhunk://#diff-c14b1b5fe0f4cf325df763f6000397571d6346b89ff9f96e07d6a46844613356L7-R26) [[10]](diffhunk://#diff-905beab46f6d65cf5754451b2d520dab9599596470e344e74a6d6540aa4641baL7-R22) [[11]](diffhunk://#diff-8f904ff150fac950788fc8bcc2c75c00d6e40729c22ab38a2ad6006f1cdd8af8R29-R48)

**Meta attribute improvements:**
* Updated `meta.changelog` and similar attributes to use `finalAttrs.version` for dynamic versioning in URLs, improving maintainability. [[1]](diffhunk://#diff-d6d1bd9ca7e87b8babe91ad60c37cd353d380d2e21ebc2d85ed5608f2bf76cffL39-R37) [[2]](diffhunk://#diff-e625e8a8a3064459943959084e0c378e86360ba4188858bd11363722075c95fbL35-R37) [[3]](diffhunk://#diff-b9c1ac2e1e9d721c230f6fa954afee6944a85739f8639cf869110867f4160bbaL33-R38)

**Removal of redundant code and improved readability:**
* Eliminated unnecessary `let` bindings, intermediate variables, and redundant code blocks, leading to cleaner and more maintainable package definitions. [[1]](diffhunk://#diff-2282dd71e981c4d8ae0b455d9bdbd3816522bf7efa32c79860d4bace0856d8deL42-R37) [[2]](diffhunk://#diff-d6d1bd9ca7e87b8babe91ad60c37cd353d380d2e21ebc2d85ed5608f2bf76cffL39-R37) [[3]](diffhunk://#diff-8b382cd33cd86e337c55a8ab0ecf102a14e0cf99dbf1be0ff7aab91bbb7aa3d4L44-R39) [[4]](diffhunk://#diff-8b382cd33cd86e337c55a8ab0ecf102a14e0cf99dbf1be0ff7aab91bbb7aa3d4L59-R54) [[5]](diffhunk://#diff-df2afd4dcbc46f64747fee8685d575c98d88e6719baf9ea950495201f17b12cfL68-R61) [[6]](diffhunk://#diff-e625e8a8a3064459943959084e0c378e86360ba4188858bd11363722075c95fbL35-R37) [[7]](diffhunk://#diff-edf871fe4d22fd41fdbaed06517b94be110bb65ad84625ceebdd9846ee6e4dd7L36-R31) [[8]](diffhunk://#diff-4cf5a7e5eca240bfe78f85d47d40877b757501c91432963492613f77d4c974a6L39-R37) [[9]](diffhunk://#diff-b9c1ac2e1e9d721c230f6fa954afee6944a85739f8639cf869110867f4160bbaL33-R38) [[10]](diffhunk://#diff-c14b1b5fe0f4cf325df763f6000397571d6346b89ff9f96e07d6a46844613356L47-R40) [[11]](diffhunk://#diff-905beab46f6d65cf5754451b2d520dab9599596470e344e74a6d6540aa4641baL36-R33) [[12]](diffhunk://#diff-8f904ff150fac950788fc8bcc2c75c00d6e40729c22ab38a2ad6006f1cdd8af8R29-R48)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/553377
base-commit: 53fa73099316e69d0b47e5e1557570e61c83f75f
