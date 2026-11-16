From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] catch2_3: add pkgConfigModules and testMetaPkgConfig
Date: Mon, 16 Nov 2026 17:57:43 +0000
Message-ID: <589110.patch.15f3b8d0f9f3@nixpkgs.nixlore.dev>
In-Reply-To: <589110@nixpkgs.nixlore.dev>
References: <589110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589110/commits/15f3b8d0f9f34da50f0fd3cf9b1b35328af3aea6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catch2_3/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
index 22259adf7459..1331669ee390 100644
--- a/pkgs/by-name/ca/catch2_3/package.nix
+++ b/pkgs/by-name/ca/catch2_3/package.nix
@@ -5,6 +5,7 @@
   cmake,
   python3,
   spdlog,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit spdlog;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -71,5 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.boost;
     maintainers = with lib.maintainers; [ dotlambda ];
     platforms = with lib.platforms; unix ++ windows;
+    pkgConfigModules = [
+      "catch2"
+      "catch2-with-main"
+    ];
   };
 })
