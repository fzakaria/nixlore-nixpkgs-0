From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/firefox: add font rendering regression test
Date: Sun, 02 Aug 2026 00:49:27 +0000
Message-ID: <548283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548283
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preventing regressions such as https://github.com/NixOS/nixpkgs/issues/540847

The regression was actually due to a bug in fontconfig, see https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/9fc06d7048800498e30e168154e7ba7fcc8cc376

But, first, Firefox has applied fixes on their own, see https://bugzilla.mozilla.org/show_bug.cgi?id=2051021, and I think it is not in doubt that such a bug affects firefox in a way making it totally unusasble.
Hence I think this test can be also helpful to detect similar rendering issues making Firefox unusable (e.g. font coloring errors in the default config).

I tested this exact version on following nixpkgs commits (ordered topologically):
- 9a4f6ae01863: test succeeded (before regression)
  (thx for proving the hash in https://github.com/NixOS/nixpkgs/issues/540847#issuecomment-5053636006)
- f7a2e428f5d7: test failed (after regression -> expected)
  (thx for providing the hash in https://github.com/NixOS/nixpkgs/issues/540847#issuecomment-5088667036)
- 26502e2000a044f17202087ae567a4fedc850f0c: test succeeded (after fix)
  (direct parent of PR)

screenshots
### during regression

https://github.com/user-attachments/assets/5b68e1c4-9d6f-435a-b7a5-977898b8c78c

(screenshot was generated running the test interactively)

### when test succeeds

https://github.com/user-attachments/assets/8bfb5e1a-2f9d-4885-a14c-0b48d98177a9

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548283
base-commit: 3a88689e7891f2eebdeab25e1da44ce5baada5dc
