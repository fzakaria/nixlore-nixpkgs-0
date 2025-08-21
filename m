From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: 1.26.3 -> 1.26.5
Date: Thu, 21 Aug 2025 05:32:15 +0000
Message-ID: <435046.c3209056924@nixpkgs.nixlore.dev>
In-Reply-To: <435046@nixpkgs.nixlore.dev>
References: <435046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435046#issuecomment-3209056924
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forced pushed a change for vaapi: `sha256-mJDyYvOyqVZNy2KenraX13uT0fcYl+2hqBcLfc/nMpQ=` -> `sha256-tC1E22PzGVpvMyluHq0ywU0B7ydFK3Bo8aLYZiT1Xqk=`
Don't know what happened there.

I realized that when creating an overlay to use the update:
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
