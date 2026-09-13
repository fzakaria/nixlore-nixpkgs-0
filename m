From: "alpblkba" <alpblkba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] notonoto: fix builds with newer fonttools
Date: Sun, 13 Sep 2026 21:59:25 +0000
Message-ID: <563015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563015
X-GitHub-Login: alpblkba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **terraform-providers.auth0_auth0: 1.56.0 -> 1.57.0 (#562934)**
- **notonoto: fix builds with newer fonttools**


Fix the NOTONOTO font packages with current fontTools.

fontTools now preserves cmap format 14 during font merging. NOTONOTO 0.0.3 still unconditionally appends the original format 14 cmap after the merge, resulting in duplicate `(platformID, platEncID, language)` entries and causing TTX compilation to fail.

Patch `fonttools_script.py` during `postPatch` so the format 14 cmap is appended only when it is not already present.

Verified that all affected packages build successfully on `aarch64-darwin`:

- `notonoto`
- `notonoto-hs`
- `notonoto-hs-console`
- `notonoto-hs-35`
- `notonoto-console`
- `notonoto-35`

Resolves #561442
Resolves #561443
Resolves #561444
Resolves #561445
Resolves #561447
Resolves #561448

AI assistance disclosure: ChatGPT (GPT-5.6 Sol) was used to assist with debugging the build failure, reasoning about the compatibility fix, reviewing the change, and drafting this pull request description. I reviewed the resulting changes and verified all six affected packages by building them locally.


## Things done


- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563015
base-commit: fc9a6844048688e6e88e9e4ca85368397f775268
