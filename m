From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] faac: 1.50 -> 2.1 and modernize
Date: Fri, 21 Aug 2026 15:19:46 +0000
Message-ID: <555094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555094
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:
- https://github.com/knik0/faac/releases/tag/faac-2.0
- https://github.com/knik0/faac/releases/tag/faac-2.1

See commits:
- update to 2.1
- add update script
- specify and test `meta.pkgConfigModules`
- set structuredAttrs, strictDeps, separateDebugInfo
- specify `meta.mainProgram`
- update license

Regarding the license: ~~It is not clear to me why the package was previously marked `unfreeRedistributable`.~~
Notes:
- Upstream declares itself to be LGPL 2.1+
- Arch simply specified LGPL 2.1+ as the license: https://gitlab.archlinux.org/archlinux/packaging/packages/faac/-/blob/0041d75509ff1712a843419d55c8e0e0f6bec8cb/PKGBUILD
- Debian notes the differing licenses of `frontend/getopt.{c.h}`, but those are FOSS as well: https://metadata.ftp-master.debian.org/changelogs//main/f/faac/faac_2.0-1_copyright
I've updated `meta.license` to be equivalent to Debian's specification, which seems complete and correct to me.

Edit: I've since realized that upstream actually rewrote parts of the codebase to allow it to be LGPL, quote:
> Relicense: rewrite stereo, quantize, channels, bitstream, filtbank, tns, huffdata, huff2, and the MP4 output code as original work under LGPL-2.1-or-later, and drop the matching MPEG reference-code preamble from README.md, --license, and docs/. Every source file is now free software. Update the license header itself from GNU Library GPL to Lesser GPL wording.

Note to self: We can enable `faacSupport` in `gst-plugins-bad` if this is PR is merged, but we might have to use this patch from Arch, depending on whether this has been fixed in GStreamer 1.28.6 (not sure about that, but I don't really think so reading the release notes): https://gitlab.archlinux.org/archlinux/packaging/packages/gstreamer/-/blob/492411a28bb1d1b1e680d5615f2f0635942c93af/gstreamer-1.28.5-faac-2.0-compatibility.patch

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555094
base-commit: b5f85c13c62cad8677da9c2b57568f03489b669c
