From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] infamousplugins: rename from infamousPlugins
Date: Sun, 08 Feb 2026 11:06:39 +0000
Message-ID: <488280.patch.6e3931dfa833@nixpkgs.nixlore.dev>
In-Reply-To: <488280@nixpkgs.nixlore.dev>
References: <488280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488280/commits/6e3931dfa833a5b54fdc4fdc9552b9e14f0763bc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/in/infamousPlugins/package.nix | 77 ---------------------
 pkgs/by-name/in/infamousplugins/package.nix | 77 +++++++++++++++++++++
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 78 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/in/infamousPlugins/package.nix
 create mode 100644 pkgs/by-name/in/infamousplugins/package.nix

diff --git a/pkgs/by-name/in/infamousPlugins/package.nix b/pkgs/by-name/in/infamousPlugins/package.nix
deleted file mode 100644
index 483fdaddfd72..000000000000
--- a/pkgs/by-name/in/infamousPlugins/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cairomm,
-  cmake,
-  lv2,
-  libpthread-stubs,
-  libxdmcp,
-  libxft,
-  ntk,
-  pcre,
-  fftwFloat,
-  zita-resampler,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "infamousPlugins";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "ssj71";
-    repo = "infamousPlugins";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-AhW4hLmCxz7yHMdxM6kOvtCXk1jEg/XtyPgt4yk1xqs=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-  ];
-  buildInputs = [
-    cairomm
-    lv2
-    libpthread-stubs
-    libxdmcp
-    libxft
-    ntk
-    pcre
-    fftwFloat
-    zita-resampler
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 2.8)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    find src -name "CMakeLists.txt" -type f | while read -r file; do
-      substituteInPlace "$file" --replace-fail \
-        'cmake_minimum_required(VERSION 2.8)' \
-        'cmake_minimum_required(VERSION 4.0)'
-    done
-  '';
-
-  meta = {
-    homepage = "https://ssj71.github.io/infamousPlugins";
-    description = "Collection of open-source LV2 plugins";
-    longDescription = ''
-      These are audio plugins in the LV2 format, developed for linux. Most are suitable for live use.
-      This collection contains:
-        * Cellular Automaton Synth - additive synthesizer, where 16 harmonics are added according to rules of elementary cellular automata
-        * Envelope Follower - a fully featured envelope follower plugin
-        * Hip2B - a distortion/destroyer plugin
-        * cheap distortion - another distortion plugin, but this one I wanted to get it as light as possible
-        * stuck - a clone of the electro-harmonix freeze
-        * power cut - this effect is commonly called tape stop
-        * power up - the opposite of the power cut
-        * ewham - a whammy style pitchshifter
-        * lushlife - a simulated double tracking plugin capable of everything from a thin beatle effect to thick lush choruses to weird outlandish effects
-    '';
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-    mainProgram = "infamous-rule";
-  };
-})
diff --git a/pkgs/by-name/in/infamousplugins/package.nix b/pkgs/by-name/in/infamousplugins/package.nix
new file mode 100644
index 000000000000..89bad210bd0f
--- /dev/null
+++ b/pkgs/by-name/in/infamousplugins/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cairomm,
+  cmake,
+  lv2,
+  libpthread-stubs,
+  libxdmcp,
+  libxft,
+  ntk,
+  pcre,
+  fftwFloat,
+  zita-resampler,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "infamousplugins";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "ssj71";
+    repo = "infamousPlugins";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-AhW4hLmCxz7yHMdxM6kOvtCXk1jEg/XtyPgt4yk1xqs=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+  buildInputs = [
+    cairomm
+    lv2
+    libpthread-stubs
+    libxdmcp
+    libxft
+    ntk
+    pcre
+    fftwFloat
+    zita-resampler
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.8)' \
+      'cmake_minimum_required(VERSION 4.0)'
+    find src -name "CMakeLists.txt" -type f | while read -r file; do
+      substituteInPlace "$file" --replace-fail \
+        'cmake_minimum_required(VERSION 2.8)' \
+        'cmake_minimum_required(VERSION 4.0)'
+    done
+  '';
+
+  meta = {
+    homepage = "https://ssj71.github.io/infamousPlugins";
+    description = "Collection of open-source LV2 plugins";
+    longDescription = ''
+      These are audio plugins in the LV2 format, developed for linux. Most are suitable for live use.
+      This collection contains:
+        * Cellular Automaton Synth - additive synthesizer, where 16 harmonics are added according to rules of elementary cellular automata
+        * Envelope Follower - a fully featured envelope follower plugin
+        * Hip2B - a distortion/destroyer plugin
+        * cheap distortion - another distortion plugin, but this one I wanted to get it as light as possible
+        * stuck - a clone of the electro-harmonix freeze
+        * power cut - this effect is commonly called tape stop
+        * power up - the opposite of the power cut
+        * ewham - a whammy style pitchshifter
+        * lushlife - a simulated double tracking plugin capable of everything from a thin beatle effect to thick lush choruses to weird outlandish effects
+    '';
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+    mainProgram = "infamous-rule";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 279d3b6b9079..6f9c9c9d846f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -899,6 +899,7 @@ mapAliases {
   immersed-vr = throw "'immersed-vr' has been renamed to/replaced by 'immersed'"; # Converted to throw 2025-10-27
   inconsolata-nerdfont = throw "'inconsolata-nerdfont' has been renamed to/replaced by 'nerd-fonts.inconsolata'"; # Converted to throw 2025-10-27
   incrtcl = throw "'incrtcl' has been renamed to/replaced by 'tclPackages.incrtcl'"; # Converted to throw 2025-10-27
+  infamousPlugins = infamousplugins; # Added 2026-02-08
   inotifyTools = throw "'inotifyTools' has been renamed to/replaced by 'inotify-tools'"; # Converted to throw 2025-10-27
   insync-emblem-icons = throw "'insync-emblem-icons' has been removed, use 'insync-nautilus' instead"; # Added 2025-05-14
   invalidateFetcherByDrvHash = throw "'invalidateFetcherByDrvHash' has been renamed to/replaced by 'testers.invalidateFetcherByDrvHash'"; # Converted to throw 2025-10-27
