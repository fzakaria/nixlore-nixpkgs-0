From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keepassxc: 2.7.10 -> 2.7.11
Date: Mon, 24 Nov 2025 01:53:55 +0000
Message-ID: <464433.patch.a5385f682070@nixpkgs.nixlore.dev>
In-Reply-To: <464433@nixpkgs.nixlore.dev>
References: <464433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464433/commits/a5385f682070560788549d560dd1b6b1ac3d236d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/keepassxreboot/keepassxc/releases/tag/2.7.11
Diff: https://github.com/keepassxreboot/keepassxc/compare/2.7.10...2.7.11
---
 pkgs/by-name/ke/keepassxc/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 9664f170f761..bb1e03291b85 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   libsForQt5,
 
@@ -38,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keepassxc";
-  version = "2.7.10";
+  version = "2.7.11";
 
   src = fetchFromGitHub {
     owner = "keepassxreboot";
     repo = "keepassxc";
     tag = finalAttrs.version;
-    hash = "sha256-FBoqCYNM/leN+w4aV0AJMx/G0bjHbI9KVWrnmq3NfaI=";
+    hash = "sha256-Hec3RBC/f0GV6ZBniy+BjMAkABlg111mShrQv0aYm6g=";
   };
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (toString [
@@ -57,13 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./darwin.patch
-    # Fixes a static_cast related compilation issue by converting to dynamic cast.
-    # Will be included in next release > 2.7.10 and can be dropped on bump.
-    (fetchpatch2 {
-      name = "fix-botan-3.10.patch";
-      url = "https://github.com/keepassxreboot/keepassxc/commit/fedcbf60c5c0dc7c3602c49a984d53a45c154c73.patch";
-      hash = "sha256-UntT7/LDjslyqHqt5gJjzC/vMw/RVZLNj2ZxzBPL9xI=";
-    })
   ];
 
   cmakeFlags = [
