From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldacbt: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 18:46:21 +0000
Message-ID: <595710.patch.e127319996c0@nixpkgs.nixlore.dev>
In-Reply-To: <595710@nixpkgs.nixlore.dev>
References: <595710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595710/commits/e127319996c020f01f1d91f521bf71c6346ad0a4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ld/ldacbt/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ld/ldacbt/package.nix b/pkgs/by-name/ld/ldacbt/package.nix
index 62ade6e1b577..ded3b0bc6651 100644
--- a/pkgs/by-name/ld/ldacbt/package.nix
+++ b/pkgs/by-name/ld/ldacbt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   meson,
   ninja,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
     ' src/ldacBT_api.c > VERSION
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Sony LDAC Bluetooth decoder library (from AOSP via open-vela)";
     homepage = "https://github.com/open-vela/external_libldac";
@@ -58,5 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
     # libldac code detects & #error's out on non-LE byte order
     platforms = lib.platforms.littleEndian;
     maintainers = with lib.maintainers; [ qweered ];
+    pkgConfigModules = [
+      "ldacBT-abr"
+      "ldacBT-dec"
+      "ldacBT-enc"
+    ];
   };
 })
