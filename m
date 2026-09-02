From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] [26.05] discord: backport various changes
Date: Wed, 02 Sep 2026 19:37:42 +0000
Message-ID: <559257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559257
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have compared the history of both branches. Some minor changes were already backported individually. I have skipped the following backports:

- d4dfed7be328ce1fb8894bba42b82028c3142ef9 drops x86_64-darwin, still supported on 26.05
- c7404c9232864bbdd6d4843f494f64bf8126c567 treewide-ish change
- 3ab69ab334af0d41158c79aa068f22b51dfedc72 FHSEnv seems like a breaking change
- 1313b4a16fe102bbbbee93e42c20dc8c8ecc0824 fix for FHSEnv
- 49145654ab02b01068f5b162aa4ace86e08ee6b3 another fix for FHSEnv
- fb2e88a8654c557610c3302c6da8076d70e3d066 conflicts due to FHSEnv changes. Not useful anyway

Final list of backports:

- 4c292ca105ef5cd71baa25442cb55cedf1970831
- 4f71495cda64a70e8110aa65e960b8c801eb4ce0
- f9353dfb9fa3ab72a192ef0996b5c74481c3605d
- 6620a6f892ce7124db36db579f4c1754e66dd296
- c62a8ae7df9a2ad7866f5e4b3172f1bd29946bfe
- 232594377388c8653560d53a61583c8f3ef7bd76
- ca5951dfa6746b75d508da490f516e4e57b27f9f
- acd42e97ecdf3dd848b1fab9aa2ac0e8887d0a31
- 6df59e4f296f179bff54143d17f38a8b8bc8c108
- edea913b8a59d9f3b329ffc555f1aea25b902486
- 348c5a807d5ebab8584162e0ac1a88112cb75f3a
- 33ab1ada2af94cbf3d7c80f07978db1f15911369
- 14b4e9abf85117eae055a691220f24490c32e567
- ca75742496ade81a53998c2b46fde31d460b7dd2
- 233963a0d00927bb41fdd9cc1cc1b48874061cc8
- 1b6fef720d3b61a9bcffaeb536017e17d318f35e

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
GitHub: https://github.com/NixOS/nixpkgs/pull/559257
base-commit: 948d2b074e5b8419d7dddb88a1d25b970846d263
