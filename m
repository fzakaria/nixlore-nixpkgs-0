From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shortwave: fix missing glib-networking buildInput
Date: Sat, 20 Jun 2026 17:19:00 +0000
Message-ID: <533663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533663
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like Shortwave, but one bug has been driving me up the wall.

Several HTTPS radio stations just won't play. Logging:

- "Internal data stream error. (reason error (-5))"
- "Stream doesn't contain enough data."

This exists as an issue at upstream & I've even commented on it, with no avail. [gitlab.gnome.org:World/Shortwave#652](https://gitlab.gnome.org/World/Shortwave/-/work_items/652)

After quite a bit of digging, I found that TLS Support was unavailable for Shortwave. Libsoup needs glib-networking to do HTTPS, but it's a runtime plugin (loaded through GIO_EXTRA_MODULES, not linked at build time) so it never ends up in the closure unless you list it explicitly.

Adding `glib-networking` to buildInputs fixed every broken station for me.

Noteable stations to that would error out before this patch:
- "[DnB&EDM](https://www.radio-browser.info/history/e2f8a671-835a-4223-ad0f-33ac7aa9ed05)" (with URL: `https://edmdnb.com:448/radio/8000/radio.mp3`)
- "[Classic Vinyl HD](https://www.radio-browser.info/history/d1a54d2e-623e-4970-ab11-35f7b56c5ec3)" (with URL: `https://icecast.walmradio.com:8443/classic`)
- "[Adroit Jazz Underground](https://www.radio-browser.info/history/ea8059be-d119-4de3-b27b-0d9bd6aedb17)" (with URL: `https://icecast.walmradio.com:8443/jazz`)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/533663
base-commit: 93b9af4f8d0380d23de2e299108de7a217ee7e9d
