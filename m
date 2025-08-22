From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjump: drop
Date: Fri, 22 Aug 2025 01:19:13 +0000
Message-ID: <435737.patch.a3457a7bb166@nixpkgs.nixlore.dev>
In-Reply-To: <435737@nixpkgs.nixlore.dev>
References: <435737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435737/commits/a3457a7bb16658ad9a4495dcd25bc376c9907b89
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version is considered a separate project, and the old version of the software should be deprecated and removed.
---
 .../audio/pd-plugins/zexy/default.nix         | 47 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/audio/pd-plugins/zexy/default.nix

diff --git a/pkgs/applications/audio/pd-plugins/zexy/default.nix b/pkgs/applications/audio/pd-plugins/zexy/default.nix
deleted file mode 100644
index 642ccee603b8..000000000000
--- a/pkgs/applications/audio/pd-plugins/zexy/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoconf,
-  automake,
-  puredata,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "zexy";
-  version = "2.2.4";
-
-  src = fetchurl {
-    url = "https://puredata.info/downloads/zexy/releases/${version}/${pname}-${version}.tar.gz";
-    sha256 = "1xpgl82c2lc6zfswjsa7z10yhv5jb7a4znzh3nc7ffrzm1z8vylp";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-  ];
-  buildInputs = [ puredata ];
-
-  preBuild = ''
-    export LD=$CXX
-    cd src/
-    for i in ${puredata}/include/pd/*; do
-      ln -s $i .
-    done
-    ./bootstrap.sh
-    ./configure --enable-lpt=no --prefix=$out
-  '';
-
-  postInstall = ''
-    mv $out/lib/pd/extra/zexy $out
-    rm -rf $out/lib
-  '';
-
-  meta = {
-    description = "Swiss army knife for puredata";
-    homepage = "http://puredata.info/downloads/zexy";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 56f14e523835..f870c027b1e2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2439,6 +2439,7 @@ mapAliases {
     zeroad-unwrapped = lib.warnOnInstantiate "'zeroadPackages.zeroad-unwrapped' has been renamed to 'zeroad-unwrapped'" zeroad-unwrapped; # Added 2025-03-22
   };
   zeromq4 = zeromq; # Added 2024-11-03
+  zexy = throw "'zexy' has been removed as it is unmaintained"; # Added 2025-08-22
   zfsStable = zfs; # Added 2024-02-26
   zfsUnstable = zfs_unstable; # Added 2024-02-26
   zfs_2_1 = throw "zfs 2.1 has been removed as it is EOL. Please upgrade to a newer version"; # Added 2024-12-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3072866de458..757903812127 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13905,10 +13905,6 @@ with pkgs;
 
   zeroc-ice-cpp11 = zeroc-ice.override { cpp11 = true; };
 
-  zexy = callPackage ../applications/audio/pd-plugins/zexy {
-    autoconf = buildPackages.autoconf269;
-  };
-
   zed-editor-fhs = zed-editor.fhs;
 
   zgv = callPackage ../applications/graphics/zgv {
