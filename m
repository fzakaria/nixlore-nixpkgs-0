From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] linphonePackages.linphone-desktop: 6.1.0 -> 6.2.0
Date: Thu, 06 Aug 2026 16:16:35 +0000
Message-ID: <549923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549923
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

BC's Gitlab is somewhat stable right now, which means I was finally able to update Linphone to 6.2.0!

Couple things of note:
- we're now also rolling BC's fork of `zxing-cpp`, since `liblinphone` refuses to build with `zxing-cpp>=3.0.0`
- we update `linphone-sdk` to 5.5.13 instead of 5.5.15 (current latest version), since `linphone-desktop` actually doesn't build cleanly against 5.5.14 onwards, as they deprecated a function that `linphone-desktop` uses

---

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

Note for reviewers: You may need to re-run the builds multiple times if FOD fetching fails, since BC's Gitlab is notoriously unstable and may refuse connections on a whim :melting_face: 

---

LLM / AI use disclosure: I used DeepSeek V4 Flash 0731 to produce the `postPatch` phase to get `bc-zxing-cpp` to build. Tool use has been included in the relevant commit, all other changes are from me directly (including any research done).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549923
base-commit: 871231976ecee298cfb43f27087227dff5a0ba59
