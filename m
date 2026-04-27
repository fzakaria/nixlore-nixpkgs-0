From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Mon, 27 Apr 2026 14:44:10 +0000
Message-ID: <514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See 1.28.0 and following release notes:
- https://gstreamer.freedesktop.org/
- https://gstreamer.freedesktop.org/releases/1.28

~~Does anyone have opinions about whether this should make the cut for 26.05? I think 1.28 shouldn't cause many issues, but otoh I don't see a reason to rush this into 26.05.~~

Note:
- There currently is an issue building devdocs for orc, see #514723. PR #431131 would likely fix the issue.
- Based on the request in #512439 I've enabled separateDebugInfo for most gstreamer packages where it makes sense
- I also went ahead and enabled __structuredAttrs and strictDeps for most packages. The change is in a separate commit to make a potential revert easier.
- There is now a warning for `gst-vaapi` since it has been removed upstream. The old version 1.26.11 still builds fine against gstreamer 1.28, but consumers of gst-vaapi should prefer using gst-plugins-bad in the future. (I hope `lib.warn` is a good fit for this, I haven't really added a warning before and AFAIK there is no guideline documentation regarding which warning mechanism is correct)

TODO:

- [x] gstreamer-vaapi has been removed by upstream, should we remove/deprecate it as well?

Closes #492107 and #512439.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514056
base-commit: 546a6c96393dc620779c41ba8d5511446d54b720
