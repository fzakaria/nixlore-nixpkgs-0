From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlcheck: fix build on darwin
Date: Sat, 30 May 2026 08:06:14 +0000
Message-ID: <525869.patch.b5f21d23bd41@nixpkgs.nixlore.dev>
In-Reply-To: <525869@nixpkgs.nixlore.dev>
References: <525869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525869/commits/b5f21d23bd41fca5bc4a264a515d2018ae3c95c8
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlcheck/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlcheck/package.nix b/pkgs/by-name/sq/sqlcheck/package.nix
index 2018419145f8..4221c8e20c65 100644
--- a/pkgs/by-name/sq/sqlcheck/package.nix
+++ b/pkgs/by-name/sq/sqlcheck/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-error=character-conversion";
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   meta = {
@@ -45,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "sqlcheck";
     license = lib.licenses.asl20;
     platforms = with lib.platforms; unix ++ windows;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [ h7x4 ];
   };
 })
