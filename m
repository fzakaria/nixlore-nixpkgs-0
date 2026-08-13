From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/34] various: migrate to finalAttrs pattern
Date: Thu, 13 Aug 2026 20:20:05 +0000
Message-ID: <552408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552408
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors several Nix package definitions to use the `finalAttrs` argument in their `mkDerivation` calls instead of relying on `rec` and direct variable references. This change improves consistency and maintainability by ensuring that attribute references within derivations are always up-to-date and correctly scoped. The updates also replace usages of variables like `version`, `src`, and others with their `finalAttrs` equivalents throughout the build scripts and metadata.

**Refactoring to use `finalAttrs` and improving attribute references:**

* Updated all package derivations in the affected files to use `stdenv.mkDerivation (finalAttrs: { ... })` or `stdenvNoCC.mkDerivation (finalAttrs: { ... })` instead of the previous `rec` form, aligning them with modern Nixpkgs best practices. [[1]](diffhunk://#diff-c0aaee3affaea484b20fbf4dcb664d5c7485fc14ba06bc7c93402a9acf5df268L7-R16) [[2]](diffhunk://#diff-4f9d53866607489d2bdbb6fcd54cedea1d91a91a068f19bf929bf4c9c389abb9L7-R12) [[3]](diffhunk://#diff-e47d865faaf0ac632e7167f7a65916757abd570cdd33df691a8828cfe0c3eed0L36-R43) [[4]](diffhunk://#diff-ef51b178a348dcd844fe2f8aa3a41810a892c397879c7787a97b628d644d2991L7-R14) [[5]](diffhunk://#diff-2664b129e5c4ee7ab926a00116d4ca9fbb1e9e7f6d7e5f9f40dad6a75c92d554L9-R16) [[6]](diffhunk://#diff-aae5120ec5d49884ecab3c846599ffd070c0fbfff26b81437c9dae2eb93aaf55L7-R12) [[7]](diffhunk://#diff-bf4ed02ae4be40cf4ba699fb36d148ef3fc212c3fbc3b5c1d4c71903cf75845aL8-R8) [[8]](diffhunk://#diff-ec97d0c7fe9e33715125e051343274139282b8a28a435e10686b4d6f03d84915L8-R13) [[9]](diffhunk://#diff-0e7e0b2243485680e4fbe44bd1a8f4b977d0d1bc8e4cc04081379124dce5ac55L20-R29) [[10]](diffhunk://#diff-03060d4f782b9bd93216e17eec09b6e23d0af866c2b04dca33af5c9c3dc7ad15L7-R12) [[11]](diffhunk://#diff-db0eddbbc6e9ee27d87a6cb9e28a26677410019459687bd77d233c4c321ad0dcL10-R15) [[12]](diffhunk://#diff-14146b6ca03a4860081c9ab7b47cbab500f72a60e6f1c08d4fdd1edca9700704L8-R8) [[13]](diffhunk://#diff-17655f3de1ee6c2e40ac1978bc92b1df6c3fd63c5d34f33f887b509ae716030cL103-R117) [[14]](diffhunk://#diff-f085a881548d36955fa0ced2b1d6ef28aaee0aaa4dc6fa47af15bbdc55cbdee5L27-R34)

* Replaced all direct references to attributes like `version`, `src`, `teensyduino_version`, `arduino_dist_src`, `rpath`, and others within derivations and build scripts with their `finalAttrs` equivalents (e.g., `finalAttrs.version`, `finalAttrs.src`). This ensures correct scoping and prevents accidental capture of outer scope variables. [[1]](diffhunk://#diff-c0aaee3affaea484b20fbf4dcb664d5c7485fc14ba06bc7c93402a9acf5df268L7-R16) [[2]](diffhunk://#diff-4f9d53866607489d2bdbb6fcd54cedea1d91a91a068f19bf929bf4c9c389abb9L7-R12) [[3]](diffhunk://#diff-e47d865faaf0ac632e7167f7a65916757abd570cdd33df691a8828cfe0c3eed0L36-R43) [[4]](diffhunk://#diff-ef51b178a348dcd844fe2f8aa3a41810a892c397879c7787a97b628d644d2991L7-R14) [[5]](diffhunk://#diff-2664b129e5c4ee7ab926a00116d4ca9fbb1e9e7f6d7e5f9f40dad6a75c92d554L9-R16) [[6]](diffhunk://#diff-aae5120ec5d49884ecab3c846599ffd070c0fbfff26b81437c9dae2eb93aaf55L7-R12) [[7]](diffhunk://#diff-bf4ed02ae4be40cf4ba699fb36d148ef3fc212c3fbc3b5c1d4c71903cf75845aL18-R18) [[8]](diffhunk://#diff-ec97d0c7fe9e33715125e051343274139282b8a28a435e10686b4d6f03d84915L8-R13) [[9]](diffhunk://#diff-0e7e0b2243485680e4fbe44bd1a8f4b977d0d1bc8e4cc04081379124dce5ac55L20-R29) [[10]](diffhunk://#diff-03060d4f782b9bd93216e17eec09b6e23d0af866c2b04dca33af5c9c3dc7ad15L7-R12) [[11]](diffhunk://#diff-db0eddbbc6e9ee27d87a6cb9e28a26677410019459687bd77d233c4c321ad0dcL10-R15) [[12]](diffhunk://#diff-14146b6ca03a4860081c9ab7b47cbab500f72a60e6f1c08d4fdd1edca9700704L27-R27) [[13]](diffhunk://#diff-17655f3de1ee6c2e40ac1978bc92b1df6c3fd63c5d34f33f887b509ae716030cL103-R117) [[14]](diffhunk://#diff-17655f3de1ee6c2e40ac1978bc92b1df6c3fd63c5d34f33f887b509ae716030cL129-R129) [[15]](diffhunk://#diff-17655f3de1ee6c2e40ac1978bc92b1df6c3fd63c5d34f33f887b509ae716030cL203-R203) [[16]](diffhunk://#diff-17655f3de1ee6c2e40ac1978bc92b1df6c3fd63c5d34f33f887b509ae716030cL227-R234) [[17]](diffhunk://#diff-17655f3de1ee6c2e40ac1978bc92b1df6c3fd63c5d34f33f887b509ae716030cL257-R257) [[18]](diffhunk://#diff-f085a881548d36955fa0ced2b1d6ef28aaee0aaa4dc6fa47af15bbdc55cbdee5L27-R34)

* Updated metadata fields and build/install commands to use `finalAttrs` attributes, such as in `meta.changelog`, `meta.description`, and file paths in install phases. [[1]](diffhunk://#diff-4f9d53866607489d2bdbb6fcd54cedea1d91a91a068f19bf929bf4c9c389abb9L35-R43) [[2]](diffhunk://#diff-aae5120ec5d49884ecab3c846599ffd070c0fbfff26b81437c9dae2eb93aaf55L21-R22) [[3]](diffhunk://#diff-ec97d0c7fe9e33715125e051343274139282b8a28a435e10686b4d6f03d84915L36-R43) [[4]](diffhunk://#diff-17655f3de1ee6c2e40ac1978bc92b1df6c3fd63c5d34f33f887b509ae716030cL203-R203) [[5]](diffhunk://#diff-17655f3de1ee6c2e40ac1978bc92b1df6c3fd63c5d34f33f887b509ae716030cL227-R234)

* Ensured all package files now close with `})` instead of `}` to match the new derivation style. [[1]](diffhunk://#diff-c0aaee3affaea484b20fbf4dcb664d5c7485fc14ba06bc7c93402a9acf5df268L41-R41) [[2]](diffhunk://#diff-4f9d53866607489d2bdbb6fcd54cedea1d91a91a068f19bf929bf4c9c389abb9L35-R43) [[3]](diffhunk://#diff-e47d865faaf0ac632e7167f7a65916757abd570cdd33df691a8828cfe0c3eed0L93-R93) [[4]](diffhunk://#diff-ef51b178a348dcd844fe2f8aa3a41810a892c397879c7787a97b628d644d2991L38-R38) [[5]](diffhunk://#diff-2664b129e5c4ee7ab926a00116d4ca9fbb1e9e7f6d7e5f9f40dad6a75c92d554L55-R55) [[6]](diffhunk://#diff-aae5120ec5d49884ecab3c846599ffd070c0fbfff26b81437c9dae2eb93aaf55L34-R34) [[7]](diffhunk://#diff-bf4ed02ae4be40cf4ba699fb36d148ef3fc212c3fbc3b5c1d4c71903cf75845aL41-R41) [[8]](diffhunk://#diff-ec97d0c7fe9e33715125e051343274139282b8a28a435e10686b4d6f03d84915L36-R43) [[9]](diffhunk://#diff-0e7e0b2243485680e4fbe44bd1a8f4b977d0d1bc8e4cc04081379124dce5ac55L99-R99) [[10]](diffhunk://#diff-03060d4f782b9bd93216e17eec09b6e23d0af866c2b04dca33af5c9c3dc7ad15L33-R33) [[11]](diffhunk://#diff-db0eddbbc6e9ee27d87a6cb9e28a26677410019459687bd77d233c4c321ad0dcL49-R49) [[12]](diffhunk://#diff-14146b6ca03a4860081c9ab7b47cbab500f72a60e6f1c08d4fdd1edca9700704L51-R51) [[13]](diffhunk://#diff-17655f3de1ee6c2e40ac1978bc92b1df6c3fd63c5d34f33f887b509ae716030cL301-R301)

These changes modernize the package definitions and help prevent subtle bugs related to variable scoping in Nix expressions.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552408
base-commit: 6c996937c38c6c05bc9fc45055c681ff13789e52
