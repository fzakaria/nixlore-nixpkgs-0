From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] stdenv/cygwin: init cross-based stdenv
Date: Tue, 30 Sep 2025 16:25:04 +0000
Message-ID: <447520.patch.b50f76797091@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/b50f76797091765abb4d0f9028376c125d6e1ad1
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cygwin/default.nix | 134 +++++++++++++++++++++++++++++++++
 pkgs/stdenv/default.nix        |   4 +-
 2 files changed, 136 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/stdenv/cygwin/default.nix

diff --git a/pkgs/stdenv/cygwin/default.nix b/pkgs/stdenv/cygwin/default.nix
new file mode 100644
index 000000000000..08ae179438db
--- /dev/null
+++ b/pkgs/stdenv/cygwin/default.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  localSystem,
+  crossSystem,
+  config,
+  overlays,
+  crossOverlays ? [ ],
+}:
+
+assert crossSystem == localSystem;
+let
+  bootStages = import ../. {
+    inherit lib overlays;
+
+    localSystem = lib.systems.elaborate "x86_64-linux";
+
+    crossSystem = localSystem;
+    crossOverlays = [ ];
+
+    # Ignore custom stdenvs when cross compiling for compatibility
+    # Use replaceCrossStdenv instead.
+    config = builtins.removeAttrs config [ "replaceStdenv" ];
+  };
+
+in
+bootStages
+++ [
+
+  (
+    prevStage:
+    let
+      name = "cygwin";
+
+      initialPath =
+        ((import ../generic/common-path.nix) { pkgs = prevStage; })
+        # needed for cygwin1.dll
+        ++ [ "/" ];
+
+      shell = "${prevStage.bashNonInteractive}/bin/bash";
+
+      stdenvNoCC = import ../generic {
+        inherit
+          config
+          initialPath
+          shell
+          fetchurlBoot
+          ;
+        name = "stdenvNoCC-${name}";
+        buildPlatform = localSystem;
+        hostPlatform = localSystem;
+        targetPlatform = localSystem;
+        cc = null;
+      };
+
+      fetchurlBoot = import ../../build-support/fetchurl {
+        inherit lib stdenvNoCC;
+        inherit (prevStage) curl;
+        inherit (config) rewriteURL hashedMirrors;
+      };
+
+      gcc = (
+        prevStage.gccFun {
+          noSysDirs = true;
+          majorMinorVersion = toString prevStage.default-gcc-version;
+          targetPackages.stdenv.cc.bintools = prevStage.stdenv.cc.bintools;
+        }
+      );
+
+    in
+    {
+      inherit config overlays stdenvNoCC;
+      stdenv = import ../generic rec {
+        name = "stdenv-cygwin";
+
+        buildPlatform = localSystem;
+        hostPlatform = localSystem;
+        targetPlatform = localSystem;
+        inherit
+          config
+          initialPath
+          fetchurlBoot
+          shell
+          ;
+
+        cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
+          inherit lib stdenvNoCC;
+          name = "${name}-cc";
+          cc = gcc;
+          isGNU = true;
+          libc = prevStage.cygwin.newlib-cygwin;
+          inherit (prevStage) gnugrep coreutils expand-response-params;
+          nativeTools = false;
+          nativeLibc = false;
+          propagateDoc = false;
+          runtimeShell = shell;
+          bintools = lib.makeOverridable (import ../../build-support/bintools-wrapper) {
+            inherit lib stdenvNoCC;
+            name = "${name}-bintools";
+            bintools = prevStage.bintools-unwrapped;
+            libc = prevStage.cygwin.newlib-cygwin;
+            inherit (prevStage) gnugrep coreutils expand-response-params;
+            nativeTools = false;
+            nativeLibc = false;
+            propagateDoc = false;
+            runtimeShell = shell;
+          };
+        };
+
+        overrides = self: super: {
+          fetchurl = lib.makeOverridable fetchurlBoot;
+          __bootstrapPackages =
+            (import ../generic/common-path.nix) { pkgs = prevStage; }
+            ++ [
+              gcc
+              gcc.lib
+            ]
+            ++ (with prevStage; [
+              curl
+              curl.dev
+              cygwin.newlib-cygwin
+              cygwin.newlib-cygwin.bin
+              cygwin.newlib-cygwin.dev
+              cygwin.w32api
+              cygwin.w32api.dev
+              bintools-unwrapped
+              gnugrep
+              coreutils
+              expand-response-params
+            ]);
+        };
+      };
+    }
+  )
+]
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 3cbe274a2f0e..80004c25ebdf 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -50,13 +50,13 @@ else if localSystem.isLinux then
   stagesLinux
 else if localSystem.isDarwin then
   stagesDarwin
+else if localSystem.isCygwin then
+  (import ./cygwin args)
 # misc special cases
 else
   {
     # switch
     x86_64-solaris = stagesNix;
-    i686-cygwin = stagesNative;
-    x86_64-cygwin = stagesNative;
     x86_64-freebsd = stagesFreeBSD;
   }
   .${localSystem.system} or stagesNative
