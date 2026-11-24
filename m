From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pciutils: add pkgConfigModules/testMetaPkgConfig/versionCheckHook
Date: Tue, 24 Nov 2026 13:26:42 +0000
Message-ID: <592571.patch.355819c47ee1@nixpkgs.nixlore.dev>
In-Reply-To: <592571@nixpkgs.nixlore.dev>
References: <592571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592571/commits/355819c47ee169bed63cf5c0a7d989d4a1ef1f34
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pciutils/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pc/pciutils/package.nix b/pkgs/by-name/pc/pciutils/package.nix
index ef38467e1fa1..f8dd341d06c4 100644
--- a/pkgs/by-name/pc/pciutils/package.nix
+++ b/pkgs/by-name/pc/pciutils/package.nix
@@ -8,7 +8,9 @@
   which,
   hwdata,
   static ? stdenv.hostPlatform.isStatic,
+  versionCheckHook,
   gitUpdater,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -70,10 +72,16 @@ stdenv.mkDerivation (finalAttrs: {
     cp --reflink=auto ${hwdata}/share/hwdata/pci.ids $out/share/pci.ids
   '';
 
-  passthru.updateScript = gitUpdater {
-    # No nicer place to find latest release.
-    url = "https://github.com/pciutils/pciutils.git";
-    rev-prefix = "v";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = gitUpdater {
+      # No nicer place to find latest release.
+      url = "https://github.com/pciutils/pciutils.git";
+      rev-prefix = "v";
+    };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -85,5 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.vcunat ]; # not really, but someone should watch it
     mainProgram = "lspci";
+    pkgConfigModules = [ "libpci" ];
   };
 })
