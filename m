From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] xcbuildHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:49 +0000
Message-ID: <425903.patch.ad0fca41f754@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/ad0fca41f7540bf2adfa367c528640d943f8f55b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcbuild/setup-hook.sh   | 32 -------------------------
 pkgs/by-name/xc/xcbuildHook/hook.sh     | 32 +++++++++++++++++++++++++
 pkgs/by-name/xc/xcbuildHook/package.nix |  6 +++++
 pkgs/top-level/all-packages.nix         |  5 ----
 4 files changed, 38 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/xc/xcbuild/setup-hook.sh
 create mode 100644 pkgs/by-name/xc/xcbuildHook/hook.sh
 create mode 100644 pkgs/by-name/xc/xcbuildHook/package.nix

diff --git a/pkgs/by-name/xc/xcbuild/setup-hook.sh b/pkgs/by-name/xc/xcbuild/setup-hook.sh
deleted file mode 100644
index cd8bfa59f1fb..000000000000
--- a/pkgs/by-name/xc/xcbuild/setup-hook.sh
+++ /dev/null
@@ -1,32 +0,0 @@
-xcbuildBuildPhase() {
-    export DSTROOT=$out
-
-    runHook preBuild
-
-    local flagsArray=()
-    concatTo flagsArray xcbuildFlags
-
-    echoCmd 'running xcodebuild' "${flagsArray[@]}"
-
-    xcodebuild SYMROOT=$PWD/Products OBJROOT=$PWD/Intermediates "${flagsArray[@]}" build
-
-    runHook postBuild
-}
-
-xcbuildInstallPhase () {
-    runHook preInstall
-
-    # not implemented
-    # xcodebuild install
-
-    runHook postInstall
-}
-
-buildPhase=xcbuildBuildPhase
-if [ -z "${installPhase-}" ]; then
-    installPhase=xcbuildInstallPhase
-fi
-
-# if [ -d "*.xcodeproj" ]; then
-#     buildPhase=xcbuildPhase
-# fi
diff --git a/pkgs/by-name/xc/xcbuildHook/hook.sh b/pkgs/by-name/xc/xcbuildHook/hook.sh
new file mode 100644
index 000000000000..cd8bfa59f1fb
--- /dev/null
+++ b/pkgs/by-name/xc/xcbuildHook/hook.sh
@@ -0,0 +1,32 @@
+xcbuildBuildPhase() {
+    export DSTROOT=$out
+
+    runHook preBuild
+
+    local flagsArray=()
+    concatTo flagsArray xcbuildFlags
+
+    echoCmd 'running xcodebuild' "${flagsArray[@]}"
+
+    xcodebuild SYMROOT=$PWD/Products OBJROOT=$PWD/Intermediates "${flagsArray[@]}" build
+
+    runHook postBuild
+}
+
+xcbuildInstallPhase () {
+    runHook preInstall
+
+    # not implemented
+    # xcodebuild install
+
+    runHook postInstall
+}
+
+buildPhase=xcbuildBuildPhase
+if [ -z "${installPhase-}" ]; then
+    installPhase=xcbuildInstallPhase
+fi
+
+# if [ -d "*.xcodeproj" ]; then
+#     buildPhase=xcbuildPhase
+# fi
diff --git a/pkgs/by-name/xc/xcbuildHook/package.nix b/pkgs/by-name/xc/xcbuildHook/package.nix
new file mode 100644
index 000000000000..f550a1671a90
--- /dev/null
+++ b/pkgs/by-name/xc/xcbuildHook/package.nix
@@ -0,0 +1,6 @@
+{ makeSetupHook, xcbuild }:
+
+makeSetupHook {
+  name = "xcbuild-hook";
+  propagatedBuildInputs = [ xcbuild ];
+} ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7a01f16158d..1a530bca7df7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7482,11 +7482,6 @@ with pkgs;
       if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
   };
 
-  xcbuildHook = makeSetupHook {
-    name = "xcbuild-hook";
-    propagatedBuildInputs = [ xcbuild ];
-  } ../by-name/xc/xcbuild/setup-hook.sh;
-
   xcodebuild = xcbuild;
 
   xxdiff = libsForQt5.callPackage ../development/tools/misc/xxdiff { };
