From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meters-lv2: rename from metersLv2
Date: Sun, 08 Feb 2026 21:04:15 +0000
Message-ID: <488476.patch.416c2763dcee@nixpkgs.nixlore.dev>
In-Reply-To: <488476@nixpkgs.nixlore.dev>
References: <488476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488476/commits/416c2763dceeacf83d3fc5a8ef384d289132ae9d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream calls the package 'meters.lv2', but dots are not allowed in
package names so i replaced that with a dash.
---
 pkgs/by-name/me/meters-lv2/package.nix | 67 ++++++++++++++++++++++++++
 pkgs/by-name/me/metersLv2/package.nix  | 67 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 3 files changed, 68 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/me/meters-lv2/package.nix
 delete mode 100644 pkgs/by-name/me/metersLv2/package.nix

diff --git a/pkgs/by-name/me/meters-lv2/package.nix b/pkgs/by-name/me/meters-lv2/package.nix
new file mode 100644
index 000000000000..605d9912349c
--- /dev/null
+++ b/pkgs/by-name/me/meters-lv2/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  lv2,
+  libGLU,
+  libGL,
+  gtk2,
+  cairo,
+  pango,
+  fftwFloat,
+  libjack2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "meters-lv2";
+  version = "0.9.20";
+  robtkVersion = "0.7.5";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    lv2
+    libGLU
+    libGL
+    gtk2
+    cairo
+    pango
+    fftwFloat
+    libjack2
+  ];
+
+  src = fetchFromGitHub {
+    owner = "x42";
+    repo = "meters.lv2";
+    rev = "v${version}";
+    sha256 = "sha256-eGXTbE83bJEDqTBltL6ZX9qa/OotCFmUxpE/aLqGELU=";
+  };
+
+  robtkSrc = fetchFromGitHub {
+    owner = "x42";
+    repo = "robtk";
+    rev = "v${robtkVersion}";
+    sha256 = "sha256-L1meipOco8esZl+Pgqgi/oYVbhimgh9n8p9Iqj3dZr0=";
+  };
+
+  postUnpack = ''
+    rm -rf $sourceRoot/robtk/
+    ln -s ${robtkSrc} $sourceRoot/robtk
+  '';
+
+  postPatch = ''
+    substituteInPlace Makefile --replace "-msse -msse2 -mfpmath=sse" ""
+  ''; # remove x86-specific flags
+
+  meter_VERSION = version;
+  enableParallelBuilding = true;
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Collection of audio level meters with GUI in LV2 plugin format";
+    mainProgram = "x42-meter";
+    homepage = "https://x42.github.io/meters.lv2/";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/me/metersLv2/package.nix b/pkgs/by-name/me/metersLv2/package.nix
deleted file mode 100644
index 820ce300b831..000000000000
--- a/pkgs/by-name/me/metersLv2/package.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  lv2,
-  libGLU,
-  libGL,
-  gtk2,
-  cairo,
-  pango,
-  fftwFloat,
-  libjack2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "meters.lv2";
-  version = "0.9.20";
-  robtkVersion = "0.7.5";
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    lv2
-    libGLU
-    libGL
-    gtk2
-    cairo
-    pango
-    fftwFloat
-    libjack2
-  ];
-
-  src = fetchFromGitHub {
-    owner = "x42";
-    repo = "meters.lv2";
-    rev = "v${version}";
-    sha256 = "sha256-eGXTbE83bJEDqTBltL6ZX9qa/OotCFmUxpE/aLqGELU=";
-  };
-
-  robtkSrc = fetchFromGitHub {
-    owner = "x42";
-    repo = "robtk";
-    rev = "v${robtkVersion}";
-    sha256 = "sha256-L1meipOco8esZl+Pgqgi/oYVbhimgh9n8p9Iqj3dZr0=";
-  };
-
-  postUnpack = ''
-    rm -rf $sourceRoot/robtk/
-    ln -s ${robtkSrc} $sourceRoot/robtk
-  '';
-
-  postPatch = ''
-    substituteInPlace Makefile --replace "-msse -msse2 -mfpmath=sse" ""
-  ''; # remove x86-specific flags
-
-  meter_VERSION = version;
-  enableParallelBuilding = true;
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  meta = {
-    description = "Collection of audio level meters with GUI in LV2 plugin format";
-    mainProgram = "x42-meter";
-    homepage = "https://x42.github.io/meters.lv2/";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..a0fd47a2ddd8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1240,6 +1240,7 @@ mapAliases {
   melmatcheq.lv2 = melmatcheq-lv2; # Added 2025-09-27
   meshlab-unstable = throw "meshlab-unstable has been removed, as it was behind meshlab"; # Added 2025-09-21
   meteo = throw "'meteo' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
+  metersLv2 = warnAlias "'metersLv2' has been renamed to 'meters-lv2'" meters-lv2; # Added 2026-02-08
   microcodeAmd = throw "'microcodeAmd' has been renamed to/replaced by 'microcode-amd'"; # Converted to throw 2025-10-27
   microcodeIntel = throw "'microcodeIntel' has been renamed to/replaced by 'microcode-intel'"; # Converted to throw 2025-10-27
   microsoft_gsl = throw "'microsoft_gsl' has been renamed to/replaced by 'microsoft-gsl'"; # Converted to throw 2025-10-27
