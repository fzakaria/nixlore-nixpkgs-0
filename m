From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/55] x11basic: move to pkgs/by-name
Date: Fri, 12 Sep 2025 07:46:45 +0000
Message-ID: <442290.patch.7d6b88478c8e@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/7d6b88478c8e1ad8d701cd542d1de87f60a6c595
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x11basic/package.nix          | 61 +++++++++++++++++++
 .../compilers/x11basic/default.nix            | 61 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 62 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/x1/x11basic/package.nix
 delete mode 100644 pkgs/development/compilers/x11basic/default.nix

diff --git a/pkgs/by-name/x1/x11basic/package.nix b/pkgs/by-name/x1/x11basic/package.nix
new file mode 100644
index 000000000000..e90eb300ffdc
--- /dev/null
+++ b/pkgs/by-name/x1/x11basic/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  automake,
+  autoconf,
+  readline,
+  libX11,
+  bluez,
+  SDL2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "X11basic";
+  version = "1.27";
+
+  src = fetchFromGitHub {
+    owner = "kollokollo";
+    repo = pname;
+    rev = version;
+    sha256 = "1hpxzdqnjl1fiwgs2vrjg4kxm29c7pqwk3g1m4p5pm4x33a3d1q2";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+  ];
+  buildInputs = [
+    readline
+    libX11
+    SDL2
+    bluez
+  ];
+
+  preConfigure = "cd src;autoconf";
+
+  configureFlags = [
+    "--with-bluetooth"
+    "--with-usb"
+    "--with-readline"
+    "--with-sdl"
+    "--with-x"
+    "--enable-cryptography"
+  ];
+
+  preInstall = ''
+    touch x11basic.{eps,svg}
+    mkdir -p $out/{bin,lib}
+    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
+    cp -r ../examples $out/share/.
+  '';
+
+  meta = with lib; {
+    homepage = "https://x11-basic.sourceforge.net/";
+    description = "Basic interpreter and compiler with graphics capabilities";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ edwtjo ];
+    platforms = platforms.unix;
+  };
+
+}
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5be1fa2d7cb..7819e2e87554 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13435,7 +13435,7 @@ with pkgs;
 
   wsjtx = qt5.callPackage ../applications/radio/wsjtx { };
 
-  x11basic = callPackage ../development/compilers/x11basic {
+  x11basic = callPackage ../by-name/x1/x11basic/package.nix {
     autoconf = buildPackages.autoconf269;
   };
 
