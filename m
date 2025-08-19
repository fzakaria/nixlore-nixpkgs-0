From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gstreamer: 1.26.3 -> 1.26.5
Date: Tue, 19 Aug 2025 17:04:10 +0000
Message-ID: <435046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435046
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

following my previous PR: https://github.com/NixOS/nixpkgs/pull/420649

## Overlay to try it now
```nix
            (final: prev: {
              gst_all_1 = prev.gst_all_1 // {
                gstreamer = prev.gst_all_1.gstreamer.overrideAttrs (oldAttrs: rec {
                  version = "1.26.5";
                  src = final.fetchurl {
                    url = "https://gstreamer.freedesktop.org/src/gstreamer/gstreamer-${version}.tar.xz";
                    hash = "sha256-Cn7bDntC2+a1dfzmGkgIo/ayDghaHq7LwCXQ7CHx53Q=";
                  };
                });
                gst-plugins-base =
                  (prev.gst_all_1.gst-plugins-base.override {
                    gstreamer = final.gst_all_1.gstreamer;
                  }).overrideAttrs
                    (oldAttrs: rec {
                      version = "1.26.5";
                      src = final.fetchurl {
                        url = "https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-base-${version}.tar.xz";
                        hash = "sha256-8MDibL7apXcyy2pXjozBOhFkvxjXN9VcMzBhxS8MSNc=";
                      };
                    });
                gst-plugins-good =
                  (prev.gst_all_1.gst-plugins-good.override {
                    gst-plugins-base = final.gst_all_1.gst-plugins-base;
                  }).overrideAttrs
                    (oldAttrs: rec {
                      version = "1.26.5";
                      src = final.fetchurl {
                        url = "https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-${version}.tar.xz";
                        hash = "sha256-6whi6TQEsHPpjsUDUOzn5mheopNsq4EYwrjpOOLL6os=";
                      };
                      # only keep the first patch in the list
                      patches = [
                        (builtins.elemAt oldAttrs.patches 0)
                      ];
                    });
                gst-plugins-bad =
                  (prev.gst_all_1.gst-plugins-bad.override {
                    gstreamer = final.gst_all_1.gstreamer;
                    gst-plugins-base = final.gst_all_1.gst-plugins-base;
                  }).overrideAttrs
                    (oldAttrs: rec {
                      version = "1.26.5";
                      src = final.fetchurl {
                        url = "https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plugins-bad-${version}.tar.xz";
                        hash = "sha256-mJDyYvOyqVZNy2KenraX13uT0fcYl+2hqBcLfc/nMpQ=";
                      };
                      # only keep the first patch in the list
                      patches = [
                        (builtins.elemAt oldAttrs.patches 0)
                      ];
                    });
                gst-plugins-ugly =
                  (prev.gst_all_1.gst-plugins-ugly.override {
                    gst-plugins-base = final.gst_all_1.gst-plugins-base;
                  }).overrideAttrs
                    (oldAttrs: rec {
                      version = "1.26.5";
                      src = final.fetchurl {
                        url = "https://gstreamer.freedesktop.org/src/gst-plugins-ugly/gst-plugins-ugly-${version}.tar.xz";
                        hash = "sha256-PfxDQ1vpfhEIFrrG1gKw8gagOFRieWg9nSU3L/En21I=";
                      };
                    });
                gst-vaapi =
                  (prev.gst_all_1.gst-vaapi.override {
                    gstreamer = final.gst_all_1.gstreamer;
                    gst-plugins-bad = final.gst_all_1.gst-plugins-bad;
                  }).overrideAttrs
                    (oldAttrs: rec {
                      version = "1.26.5";
                      src = final.fetchurl {
                        url = "https://gstreamer.freedesktop.org/src/gstreamer-vaapi/gstreamer-vaapi-${version}.tar.xz";
                        hash = "sha256-tC1E22PzGVpvMyluHq0ywU0B7ydFK3Bo8aLYZiT1Xqk=";
                      };
                    });
                gst-rtsp-server =
                  (prev.gst_all_1.gst-rtsp-server.override {
                    gst-plugins-base = final.gst_all_1.gst-plugins-base;
                    gst-plugins-bad = final.gst_all_1.gst-plugins-bad;
                  }).overrideAttrs
                    (oldAttrs: rec {
                      version = "1.26.5";
                      src = final.fetchurl {
                        url = "https://gstreamer.freedesktop.org/src/gst-rtsp-server/gst-rtsp-server-${version}.tar.xz";
                        hash = "sha256-Mo3/JFdBloPypPBsoRnP0ivrYyzuGtaDBZEhMyU1PEQ=";
                      };
                    });
                gst-libav =
                  (prev.gst_all_1.gst-libav.override {
                    gstreamer = final.gst_all_1.gstreamer;
                    gst-plugins-base = final.gst_all_1.gst-plugins-base;
                  }).overrideAttrs
                    (oldAttrs: rec {
                      version = "1.26.5";
                      src = final.fetchurl {
                        url = "https://gstreamer.freedesktop.org/src/gst-libav/gst-libav-${version}.tar.xz";
                        hash = "sha256-1t4FiE70I3bdjN6JlA97UM7Zb09vUoiOdkzYIz508FI=";
                      };
                    });
              };
            })
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin (except gst-vaapi that isn't supported)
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

side note: gstreamer v1.26.4 actually did fix the bug I was hunting back then

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435046
base-commit: 87bead22b66ba0001550d49db309fffcb4a2d9b2
