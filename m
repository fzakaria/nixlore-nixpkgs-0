From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gst_all_1: specify CPE identifier where applicable
Date: Mon, 31 Aug 2026 13:50:35 +0000
Message-ID: <558401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558401
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add CPE identifiers to GStreamer packages where applicable.

Example invocation for testing:
```shell
$ nix-instantiate --eval -A gst_all_1.gst-plugins-ugly.meta.identifiers.cpeParts
{ edition = "*"; language = "*"; other = "*"; part = "a"; product = "gstreamer"; sw_edition = "*"; target_hw = "*"; target_sw = "*"; update = "-"; vendor = "gstreamer"; version = "1.28.6"; }
$ nix-instantiate --eval -A gst_all_1.gst-plugins-ugly.meta.identifiers.cpe
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:-:*:*:*:*:*:*"
```
Example NIST NVD CPE lookup: https://nvd.nist.gov/products/cpe/search/results?keyword=cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*

Note: I'm unsure about how to handle `gst-plugins-rs`. Should we specify the version specific to the gst-plugins-rs release itself (0.15.3 at the moment) or rather the "associated" GStreamer release (if I understand correctly GStreamer also does something like a complete SDK release, which would e.g. use the `gstreamer-1.28.6` branch in the gst-plugins-rs repository, which corresponds to version 0.15.3).
Since `gst-plugins-rs` doesn't have any entry of its own in the CPE database and I couldn't find any CVE related to `gst-plugins-rs` on the spot (which would have allowed checking its CPE entry in turn), it's hard to tell which CPE would be authoritative for `gst-plugins-rs`.
I'd personally simply use the version used for GStreamer overall (i.e. currently 1.28.6 in our case), that would just look a little weird in the gst-plugins-rs derivation itself as the version would essentially come out of nowhere.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/558401
base-commit: 3cc612b7e670a35cfa49ee263f351f2865a45d28
