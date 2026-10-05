From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] calamares-nixos-extensions: fetch assets externally
Date: Mon, 05 Oct 2026 18:57:41 +0000
Message-ID: <570583.patch.c425e8701b8f@nixpkgs.nixlore.dev>
In-Reply-To: <570583@nixpkgs.nixlore.dev>
References: <570583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570583/commits/c425e8701b8fd83bf6cac43db71d3b47f296555c
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/calamares-nixos-extensions/package.nix | 145 +++++++++++++++++-
 .../src/branding/nixos/branding.desc          |   6 +-
 .../nixos/gfx-landing-declarative.png         | Bin 18547 -> 0 bytes
 .../branding/nixos/gfx-landing-reliable.png   | Bin 40960 -> 0 bytes
 .../nixos/gfx-landing-reproducible.png        | Bin 51917 -> 0 bytes
 .../src/branding/nixos/images/budgie.jpg      | Bin 131762 -> 0 bytes
 .../src/branding/nixos/images/cinnamon.jpg    | Bin 116277 -> 0 bytes
 .../src/branding/nixos/images/deepin.jpg      | Bin 116652 -> 0 bytes
 .../branding/nixos/images/enlightenment.jpg   | Bin 252002 -> 0 bytes
 .../src/branding/nixos/images/gnome.jpg       | Bin 123225 -> 0 bytes
 .../src/branding/nixos/images/lxqt.jpg        | Bin 115247 -> 0 bytes
 .../src/branding/nixos/images/mate.jpg        | Bin 216681 -> 0 bytes
 .../src/branding/nixos/images/nodesktop.jpg   | Bin 86270 -> 0 bytes
 .../src/branding/nixos/images/pantheon.jpg    | Bin 243343 -> 0 bytes
 .../src/branding/nixos/images/plasma6.jpg     | Bin 134848 -> 0 bytes
 .../src/branding/nixos/images/xfce.jpg        | Bin 129016 -> 0 bytes
 .../nixos-logomark-default-flat-none.svg      |   1 -
 .../src/branding/nixos/show.qml               |   6 +-
 .../src/branding/nixos/white.png              | Bin 48350 -> 0 bytes
 .../src/config/modules/packagechooser.conf    |  22 +--
 20 files changed, 154 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/gfx-landing-declarative.png
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/gfx-landing-reliable.png
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/gfx-landing-reproducible.png
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/budgie.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/cinnamon.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/deepin.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/enlightenment.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/gnome.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lxqt.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/mate.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/nodesktop.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/pantheon.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/plasma6.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/xfce.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/nixos-logomark-default-flat-none.svg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/white.png

[nixlore: this patch is 2245246 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/package.nix b/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/branding.desc b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/branding.desc
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/gfx-landing-declarative.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/gfx-landing-declarative.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/gfx-landing-reliable.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/gfx-landing-reliable.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/gfx-landing-reproducible.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/gfx-landing-reproducible.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/budgie.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/budgie.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/cinnamon.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/cinnamon.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/deepin.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/deepin.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/enlightenment.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/enlightenment.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/gnome.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/gnome.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lxqt.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lxqt.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/mate.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/mate.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/nodesktop.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/nodesktop.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/pantheon.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/pantheon.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/plasma6.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/plasma6.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/xfce.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/xfce.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/nixos-logomark-default-flat-none.svg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/nixos-logomark-default-flat-none.svg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/show.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/show.qml
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/white.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/white.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf

The whole patch: https://github.com/NixOS/nixpkgs/commit/c425e8701b8fd83bf6cac43db71d3b47f296555c.patch
