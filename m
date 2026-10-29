From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_27: init at 27.0.0-alpha.0.0.0
Date: Thu, 29 Oct 2026 19:00:28 +0000
Message-ID: <580635.patch.927eeda6c6f7@nixpkgs.nixlore.dev>
In-Reply-To: <580635@nixpkgs.nixlore.dev>
References: <580635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580635/commits/927eeda6c6f707148735a73e858fc8649ee387eb
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix |  2 +-
 pkgs/development/web/nodejs/v27.nix    | 54 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  3 ++
 3 files changed, 58 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/web/nodejs/v27.nix

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index c784adcdba26..8d682600afd0 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -128,7 +128,7 @@ let
   useSharedLief = lib.versionAtLeast version "25.6";
   useSharedMerve = lib.versionAtLeast version (if majorVersion == "24" then "24.14.0" else "25.6.1");
   useSharedSQLite = lib.versionAtLeast version "22.5";
-  useSharedTemporal = majorVersion == "26";
+  useSharedTemporal = lib.versionAtLeast version "26";
   useSharedZstd = lib.versionAtLeast version "22.15";
 
   sharedLibDeps = {
diff --git a/pkgs/development/web/nodejs/v27.nix b/pkgs/development/web/nodejs/v27.nix
new file mode 100644
index 000000000000..c8bf8d2ed0d9
--- /dev/null
+++ b/pkgs/development/web/nodejs/v27.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  callPackage,
+  fetchpatch2,
+  ...
+}@args:
+
+let
+  buildNodejs = callPackage ./nodejs.nix args;
+
+  gypPatches =
+    if stdenv.buildPlatform.isDarwin then
+      [
+        ./gyp-patches-set-fallback-value-for-CLT-darwin.patch
+      ]
+    else
+      [ ];
+in
+buildNodejs {
+  version = "27.0.0-alpha.0.0.0";
+  sha256 = "b603fcef5f1964bd37111d518eb275f1ebb6362a0fabb5bfaecb3234d4636a37";
+  patches =
+    (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
+      url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
+      hash = "sha256-3g4aS+NmmUYNOYRNc6UMJKYoaTlpP5Knt9UHegx+o0Y=";
+    }))
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform.isFreeBSD) [
+      # This patch is concerning.
+      # https://github.com/nodejs/node/issues/54576
+      # It is only supposed to affect clang >= 17, but I'm seeing it on clang 19.
+      # I'm keeping the predicate for this patch pretty strict out of caution,
+      # so if you see the error it's supposed to prevent, feel free to loosen it.
+      (fetchpatch2 {
+        url = "https://raw.githubusercontent.com/rubyjs/libv8-node/62476a398d4c9c1a670240a3b070d69544be3761/patch/v8-no-assert-trivially-copyable.patch";
+        hash = "sha256-hSTLljmVzYmc3WAVeRq9EPYluXGXFeWVXkykufGQPVw=";
+      })
+    ]
+    ++ [
+      ./configure-armv6-vfpv2.patch
+      ./node-npm-build-npm-package-logic.patch
+      ./use-correct-env-in-tests.patch
+      ./bin-sh-node-run-v22.patch
+      ./use-nix-codesign.patch
+
+      # TODO: remove once included in a release
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/d8e22bfdb2bf5f721453ca0b1670f98ef63f4e7f.patch?full_index=1";
+        hash = "sha256-xiwSpWMBgOiIMg1NmNGntkTztlfT6ai7h0LUlDpVvJA=";
+      })
+    ]
+    ++ gypPatches;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2990c87a198..4eaff562738f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2259,6 +2259,9 @@ with pkgs;
   nodejs-slim_26 = callPackage ../development/web/nodejs/v26.nix { };
   nodejs_26 = callPackage ../development/web/nodejs/symlink.nix { nodejs-slim = nodejs-slim_26; };
 
+  nodejs-slim_27 = callPackage ../development/web/nodejs/v27.nix { };
+  nodejs_27 = callPackage ../development/web/nodejs/symlink.nix { nodejs-slim = nodejs-slim_27; };
+
   # Update this when adding the newest nodejs major version!
   nodejs_latest = nodejs_26;
   nodejs-slim_latest = nodejs-slim_26;
