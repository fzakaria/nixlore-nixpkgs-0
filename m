From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/32] synthv1: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:21 +0000
Message-ID: <454032.patch.e1a909b7a1f4@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/e1a909b7a1f46d2b65ef2b1221c00f3cc0685d72
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/synthv1/default.nix | 42 --------------------
 pkgs/by-name/sy/synthv1/package.nix         | 44 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 44 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/audio/synthv1/default.nix
 create mode 100644 pkgs/by-name/sy/synthv1/package.nix

diff --git a/pkgs/applications/audio/synthv1/default.nix b/pkgs/applications/audio/synthv1/default.nix
deleted file mode 100644
index 4f6582a875cc..000000000000
--- a/pkgs/applications/audio/synthv1/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchurl,
-  pkg-config,
-  qtbase,
-  qttools,
-  libjack2,
-  alsa-lib,
-  liblo,
-  lv2,
-}:
-
-mkDerivation rec {
-  pname = "synthv1";
-  version = "0.9.23";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/synthv1/${pname}-${version}.tar.gz";
-    sha256 = "sha256-0V72T51icT/t9fJf4mwcMYZLjzTPnmiCbU+BdwnCmw4=";
-  };
-
-  buildInputs = [
-    qtbase
-    qttools
-    libjack2
-    alsa-lib
-    liblo
-    lv2
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = with lib; {
-    description = "Old-school 4-oscillator subtractive polyphonic synthesizer with stereo fx";
-    mainProgram = "synthv1_jack";
-    homepage = "https://synthv1.sourceforge.io/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/sy/synthv1/package.nix b/pkgs/by-name/sy/synthv1/package.nix
new file mode 100644
index 000000000000..cda48be4f6ae
--- /dev/null
+++ b/pkgs/by-name/sy/synthv1/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libjack2,
+  alsa-lib,
+  liblo,
+  lv2,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "synthv1";
+  version = "0.9.23";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/synthv1/synthv1-${finalAttrs.version}.tar.gz";
+    hash = "sha256-0V72T51icT/t9fJf4mwcMYZLjzTPnmiCbU+BdwnCmw4=";
+  };
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qttools
+    libjack2
+    alsa-lib
+    liblo
+    lv2
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "Old-school 4-oscillator subtractive polyphonic synthesizer with stereo fx";
+    mainProgram = "synthv1_jack";
+    homepage = "https://synthv1.sourceforge.io/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1098b9c343ff..5c68da360a1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13526,8 +13526,6 @@ with pkgs;
 
   stuntrally = callPackage ../games/stuntrally { boost = boost183; };
 
-  synthv1 = libsForQt5.callPackage ../applications/audio/synthv1 { };
-
   the-powder-toy = callPackage ../by-name/th/the-powder-toy/package.nix {
     lua = lua5_2;
   };
