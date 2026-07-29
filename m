From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: add `doc` output
Date: Wed, 29 Jul 2026 00:01:51 +0000
Message-ID: <546883.patch.7f1906bbd400@nixpkgs.nixlore.dev>
In-Reply-To: <546883@nixpkgs.nixlore.dev>
References: <546883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546883/commits/7f1906bbd400eadd9817839cec8da8cab4886a04
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 32 ++++++++++++++--------
 pkgs/top-level/all-packages.nix            |  1 -
 2 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 475cf78c4981..55abc1d1150d 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -97,7 +97,7 @@
   withCoredump ? true,
   withCryptsetup ? true,
   withRepart ? true,
-  withDocumentation ? true,
+  withDocumentation ? null,
   withEfi ? stdenv.hostPlatform.isEfi,
   withFido2 ? true,
   withFirstboot ? true,
@@ -191,6 +191,11 @@ assert withUkify -> (withEfi && withBootloader);
 assert withRepart -> withCryptsetup;
 assert withBootloader -> withEfi;
 
+# `warn` shoved into an `assert true` to prevent the entire file from being reformatted.
+assert lib.warnIf (withDocumentation != null) ''
+  systemd: withDocumentation has been deprecated as documentation is now unconditionally installed in the `doc` output
+'' true;
+
 let
   wantCurl = withRemote || withImportd || withImds;
 
@@ -272,7 +277,10 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
   ]
-  ++ (lib.optional (!buildLibsOnly) "man");
+  ++ (lib.optionals (!buildLibsOnly) [
+    "man"
+    "doc"
+  ]);
   separateDebugInfo = true;
   __structuredAttrs = true;
 
@@ -634,9 +642,6 @@ stdenv.mkDerivation (finalAttrs: {
       # For compatibility with dependents that use sbin instead of bin.
       ln -s bin "$out/sbin"
     ''
-    + lib.optionalString (!withDocumentation) ''
-      rm -rf $out/share/doc
-    ''
     + lib.optionalString (withKmod && !buildLibsOnly) ''
       mv $out/lib/modules-load.d $out/example
     ''
@@ -646,15 +651,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  # check udev rules exposed by systemd
-  # can't use `udevCheckHook` here as that would introduce infinite recursion
   installCheckPhase = ''
     runHook preInstallCheck
 
-    ${lib.optionalString (
-      !buildLibsOnly
-    ) "$out/bin/udevadm verify --resolve-names=late --no-style $out/lib/udev/rules.d"}
-
+    if [ -e $out/share/doc ] ; then
+      echo "error: share/doc found in 'out' output (should be in 'doc')"
+      false
+    fi
+  ''
+  # check udev rules exposed by systemd
+  # can't use `udevCheckHook` here as that would introduce infinite recursion
+  + lib.optionalString (!buildLibsOnly) ''
+    $out/bin/udevadm verify --resolve-names=late --no-style $out/lib/udev/rules.d
+  ''
+  + ''
     runHook postInstallCheck
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43d8564f9e2a..b892bf01a902 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8005,7 +8005,6 @@ with pkgs;
     withCoredump = false;
     withCryptsetup = false;
     withRepart = false;
-    withDocumentation = false;
     withEfi = false;
     withFido2 = false;
     withGcrypt = false;
