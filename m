From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] erlang: drop extra lib
Date: Sun, 19 Oct 2025 22:40:54 +0000
Message-ID: <453635.patch.a6139c3df927@nixpkgs.nixlore.dev>
In-Reply-To: <453635@nixpkgs.nixlore.dev>
References: <453635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453635/commits/a6139c3df927ae8c7c31892c1c0067f0aef7c804
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix |  2 --
 pkgs/development/beam-modules/lib.nix     | 41 -----------------------
 pkgs/top-level/beam-packages.nix          | 17 +++++++---
 3 files changed, 12 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/beam-modules/lib.nix

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index f5185bc61786..15ddc31e9347 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -8,8 +8,6 @@ let
   pkgs = __splicedPackages;
   inherit (lib) makeExtensible;
 
-  lib' = pkgs.callPackage ./lib.nix { };
-
   # FIXME: add support for overrideScope
   callPackageWithScope =
     scope: drv: args:
diff --git a/pkgs/development/beam-modules/lib.nix b/pkgs/development/beam-modules/lib.nix
deleted file mode 100644
index be16654c2d1f..000000000000
--- a/pkgs/development/beam-modules/lib.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ __splicedPackages, lib }:
-
-let
-  pkgs = __splicedPackages;
-in
-rec {
-
-  # Similar to callPackageWith/callPackage, but without makeOverridable
-  callPackageWith =
-    autoArgs: fn: args:
-    let
-      f = if pkgs.lib.isFunction fn then fn else import fn;
-      auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
-    in
-    f (auto // args);
-
-  callPackage = callPackageWith pkgs;
-
-  /*
-    Uses generic-builder to evaluate provided drv containing OTP-version
-    specific data.
-
-    drv: package containing version-specific args;
-    builder: generic builder for all Erlang versions;
-    args: arguments merged into version-specific args, used mostly to customize
-          dependencies;
-
-    Arguments passed to the generic-builder are overridable, used to
-    enable/disable high-level OTP features, like ODBC or WX support;
-
-    Please note that "mkDerivation" defined here is the one called from R16.nix
-    and similar files.
-  */
-  callErlang =
-    drv: args:
-    let
-      genericBuilder =
-        versionArgs: import ../../development/interpreters/erlang/generic-builder.nix (versionArgs // args);
-    in
-    pkgs.callPackage (import drv genericBuilder) { };
-}
diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index c46d12eca8eb..fecf5d78208b 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -6,16 +6,23 @@
   wxSupport ? true,
   systemd,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  __splicedPackages,
 }:
 
 let
   self = beam;
 
+  pkgs = __splicedPackages;
+  callErlang =
+    drv: args:
+    let
+      genericBuilder =
+        versionArgs: import ../development/interpreters/erlang/generic-builder.nix (versionArgs // args);
+    in
+    pkgs.callPackage (import drv genericBuilder) { };
 in
 
 {
-  beamLib = callPackage ../development/beam-modules/lib.nix { };
-
   latestVersion = "erlang_28";
 
   # Each
@@ -27,15 +34,15 @@ in
     #
     # Three versions are supported according to https://github.com/erlang/otp/security
 
-    erlang_28 = self.beamLib.callErlang ../development/interpreters/erlang/28.nix {
+    erlang_28 = callErlang ../development/interpreters/erlang/28.nix {
       inherit wxSupport systemdSupport;
     };
 
-    erlang_27 = self.beamLib.callErlang ../development/interpreters/erlang/27.nix {
+    erlang_27 = callErlang ../development/interpreters/erlang/27.nix {
       inherit wxSupport systemdSupport;
     };
 
-    erlang_26 = self.beamLib.callErlang ../development/interpreters/erlang/26.nix {
+    erlang_26 = callErlang ../development/interpreters/erlang/26.nix {
       inherit wxSupport systemdSupport;
     };
 
