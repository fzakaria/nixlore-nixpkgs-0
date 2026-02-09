From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] sqlite-vss: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 01:51:09 +0000
Message-ID: <488549.patch.a047ff75df96@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549/commits/a047ff75df9610c2d0f327a631cba01204053641
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlite-vss/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlite-vss/package.nix b/pkgs/by-name/sq/sqlite-vss/package.nix
index efb677e4fe0d..29152369aee8 100644
--- a/pkgs/by-name/sq/sqlite-vss/package.nix
+++ b/pkgs/by-name/sq/sqlite-vss/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isLinux gomp
   ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
 
-  SQLITE_VSS_CMAKE_VERSION = finalAttrs.version;
+  env.SQLITE_VSS_CMAKE_VERSION = finalAttrs.version;
 
   installPhase = ''
     runHook preInstall
