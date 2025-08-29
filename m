From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x11basic: drop
Date: Fri, 29 Aug 2025 02:29:47 +0000
Message-ID: <438097.patch.d61fb064efd2@nixpkgs.nixlore.dev>
In-Reply-To: <438097@nixpkgs.nixlore.dev>
References: <438097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438097/commits/d61fb064efd249f0faa5dd36482e245d3ada2cb0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream code has not been updated for nearly three years. The latest upstream tag is 1.28-65. In nixpkgs, this package has not been updated in time, and since the maintainer first added it, they have never modified the corresponding files.
---
 .../compilers/x11basic/default.nix            | 61 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/development/compilers/x11basic/default.nix

diff --git a/pkgs/development/compilers/x11basic/default.nix b/pkgs/development/compilers/x11basic/default.nix
deleted file mode 100644
index e90eb300ffdc..000000000000
--- a/pkgs/development/compilers/x11basic/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  automake,
-  autoconf,
-  readline,
-  libX11,
-  bluez,
-  SDL2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "X11basic";
-  version = "1.27";
-
-  src = fetchFromGitHub {
-    owner = "kollokollo";
-    repo = pname;
-    rev = version;
-    sha256 = "1hpxzdqnjl1fiwgs2vrjg4kxm29c7pqwk3g1m4p5pm4x33a3d1q2";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    readline
-    libX11
-    SDL2
-    bluez
-  ];
-
-  preConfigure = "cd src;autoconf";
-
-  configureFlags = [
-    "--with-bluetooth"
-    "--with-usb"
-    "--with-readline"
-    "--with-sdl"
-    "--with-x"
-    "--enable-cryptography"
-  ];
-
-  preInstall = ''
-    touch x11basic.{eps,svg}
-    mkdir -p $out/{bin,lib}
-    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
-    cp -r ../examples $out/share/.
-  '';
-
-  meta = with lib; {
-    homepage = "https://x11-basic.sourceforge.net/";
-    description = "Basic interpreter and compiler with graphics capabilities";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ edwtjo ];
-    platforms = platforms.unix;
-  };
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..08dee74f0832 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2454,6 +2454,7 @@ mapAliases {
 
   ### X ###
 
+  x11basic = throw "'x11basic' has been removed as it is unmaintained"; # Added 2025-08-29
   x11idle = throw "'x11idle' has been removed as the upstream is no longer available. Please see 'xprintidle' as an alternative"; # Added 2025-03-10
   x509-limbo = throw "'x509-limbo' has been removed from nixpkgs"; # Added 2024-10-22
   xarchive = throw "'xarchive' has been removed due to lack of maintenance upstream. Consider using 'file-roller' instead"; # Added 2024-10-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4065cb327e2..3257257fa142 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13600,10 +13600,6 @@ with pkgs;
 
   wsjtx = qt5.callPackage ../applications/radio/wsjtx { };
 
-  x11basic = callPackage ../development/compilers/x11basic {
-    autoconf = buildPackages.autoconf269;
-  };
-
   x2goclient = callPackage ../applications/networking/remote/x2goclient { };
 
   x2gokdriveclient = libsForQt5.callPackage ../applications/networking/remote/x2gokdriveclient { };
