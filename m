From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] lv2-cpp-tools: drop
Date: Sun, 09 Aug 2026 15:06:53 +0000
Message-ID: <550819.patch.6c60d01d68bf@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/6c60d01d68bf24cb6ede72ab275d6414c4d0a8be
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the deprecated gtk2 via gtkmm2.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/lv/lv2-cpp-tools/package.nix | 40 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/lv/lv2-cpp-tools/package.nix

diff --git a/pkgs/by-name/lv/lv2-cpp-tools/package.nix b/pkgs/by-name/lv/lv2-cpp-tools/package.nix
deleted file mode 100644
index 7ce53649e37d..000000000000
--- a/pkgs/by-name/lv/lv2-cpp-tools/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  pkg-config,
-  lv2,
-  gtkmm2,
-  boost,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lv2-cpp-tools";
-  version = "1.0.5";
-
-  src = fetchzip {
-    url = "https://deb.debian.org/debian/pool/main/l/lv2-c++-tools/lv2-c++-tools_${finalAttrs.version}.orig.tar.bz2";
-    sha256 = "039bq7d7s2bhfcnlsfq0mqxr9a9iqwg5bwcpxfi24c6yl6krydsi";
-  };
-
-  preConfigure = ''
-    sed -r 's,/bin/bash,${stdenv.shell},g' -i ./configure
-    sed -r 's,/sbin/ldconfig,ldconfig,g' -i ./Makefile.template
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    lv2
-    gtkmm2
-    boost
-  ];
-
-  meta = {
-    homepage = "http://ll-plugins.nongnu.org/hacking.html";
-    description = "Tools and libraries that may come in handy when writing LV2 plugins in C++";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.michalrus ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af07103b6d92..b55b632e60e5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1537,6 +1537,7 @@ mapAliases {
   luminanceHDR = throw "'luminanceHDR' has been removed as it depended on EOL qt5 webengine and was unmaintained"; # Added 2026-04-17
   lunarvim = throw "'lunarvim' has been removed since it was abandoned upstream and relied on an older version of 'neovim' to work properly"; # Added 2026-02-05
   lunatic = throw "'lunatic' has been removed, as it is unmaintained"; # Added 2026-05-04
+  lv2-cpp-tools = throw "'lv2-cpp-tools' has been removed as it depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   lxappearance-gtk2 = throw "'lxappearance-gtk2' was removed because it depended on the deprecated GTK2 engine. Consider using the GTK3-based 'lxappearance' instead."; # Added 2026-07-22
   lxd = throw "
     LXD has been removed from NixOS due to lack of Nixpkgs maintenance.
