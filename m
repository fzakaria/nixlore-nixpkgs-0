From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] juce.projucerHook: add `--fix-missing-dependencies` and propagate common deps
Date: Thu, 14 May 2026 13:51:16 +0000
Message-ID: <520105.patch.cff23eea6f68@nixpkgs.nixlore.dev>
In-Reply-To: <520105@nixpkgs.nixlore.dev>
References: <520105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520105/commits/cff23eea6f68f2f5e0791e14c01fe74c87789e23
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/juce/projucer-hook.sh |  4 +--
 pkgs/by-name/ju/juce/projucerHook.nix | 37 +++++++++++++++++++++++++--
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ju/juce/projucer-hook.sh b/pkgs/by-name/ju/juce/projucer-hook.sh
index 26db22a9d768..95c6aac96244 100644
--- a/pkgs/by-name/ju/juce/projucer-hook.sh
+++ b/pkgs/by-name/ju/juce/projucer-hook.sh
@@ -5,11 +5,11 @@ set -e
 projucerConfigurePhase() {
   runHook preConfigure
 
-  Projucer --set-global-search-path linux defaultJuceModulePath @src@/modules
+  Projucer --set-global-search-path linux defaultJuceModulePath @juce@/modules
   if [ -n "${jucerUserModules-}" ]; then
     Projucer --set-global-search-path linux defaultUserModulePath "$jucerUserModules"
   fi
-  Projucer --resave "${jucerFile:-$pname.jucer}"
+  Projucer --resave "${jucerFile:-$pname.jucer}" --fix-missing-dependencies
 
   runHook postConfigure
 }
diff --git a/pkgs/by-name/ju/juce/projucerHook.nix b/pkgs/by-name/ju/juce/projucerHook.nix
index 380c2be39d05..3896d37d6052 100644
--- a/pkgs/by-name/ju/juce/projucerHook.nix
+++ b/pkgs/by-name/ju/juce/projucerHook.nix
@@ -1,11 +1,44 @@
 {
   makeSetupHook,
   lib,
-  callPackage,
+  juce,
+  writableTmpDirAsHomeHook,
+  alsa-lib,
+  curl,
+  gtk3,
+  libGL,
+  libx11,
+  libxcursor,
+  libxext,
+  libxinerama,
+  libxrandr,
+  pkg-config,
+  webkitgtk_4_1,
 }:
 makeSetupHook {
   name = "projucer-hook";
-  propagatedBuildInputs = [ (callPackage ./package.nix { }) ];
+
+  propagatedBuildInputs = [
+    juce
+    writableTmpDirAsHomeHook
+    pkg-config
+  ];
+
+  depsTargetTargetPropagated = [
+    alsa-lib
+    curl
+    gtk3
+    libGL
+    libx11
+    libxcursor
+    libxext
+    libxinerama
+    libxrandr
+    webkitgtk_4_1
+  ];
+
+  substitutions.juce = juce.src;
+
   meta = {
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
