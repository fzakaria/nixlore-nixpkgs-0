From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] scalp: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:15:54 +0000
Message-ID: <483404.patch.46d8f7d28711@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/46d8f7d2871183dedd3242b2fc6e7171b0d147c2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scalp/package.nix b/pkgs/by-name/sc/scalp/package.nix
index f574d7467d8c..ca457f21bd87 100644
--- a/pkgs/by-name/sc/scalp/package.nix
+++ b/pkgs/by-name/sc/scalp/package.nix
@@ -12,7 +12,7 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "scalp";
   version = "0-unstable-2024-08-28";
 
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     ];
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTS" doCheck)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.doCheck)
   ]
   ++ lib.optionals withGurobi [
     (lib.cmakeFeature "GUROBI_ROOT_DIR" "${gurobi}")
@@ -77,4 +77,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ wegank ];
   };
-}
+})
