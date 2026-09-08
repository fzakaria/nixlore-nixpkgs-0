From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvgrab: 2016-05-16 -> 3.5.2, adopt
Date: Tue, 08 Sep 2026 08:24:01 +0000
Message-ID: <561187.patch.a82bf9d4085a@nixpkgs.nixlore.dev>
In-Reply-To: <561187@nixpkgs.nixlore.dev>
References: <561187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561187/commits/a82bf9d4085a26aa5878b4a88234e3f34de302a4
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ddennedy/dvgrab/releases/tag/v3.5.2
Diff: https://github.com/ddennedy/dvgrab/compare/e46042e0c7b3523b6854ee547b0534e8310b7460...v3.5.2

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/dv/dvgrab/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dv/dvgrab/package.nix b/pkgs/by-name/dv/dvgrab/package.nix
index f4965d34ac41..bd788f940ae8 100644
--- a/pkgs/by-name/dv/dvgrab/package.nix
+++ b/pkgs/by-name/dv/dvgrab/package.nix
@@ -12,16 +12,16 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dvgrab";
-  version = "2016-05-16";
+  version = "3.5.2";
 
   src = fetchFromGitHub {
     # mirror of original project with some build fixes
     owner = "ddennedy";
     repo = "dvgrab";
-    rev = "e46042e0c7b3523b6854ee547b0534e8310b7460";
-    sha256 = "17qy76fjpzrbxm4pj0ljx5lbimxryv24fvr13jwkh24j85dxailn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SAxI0jYSmNCwhz921nIhMcYVrpwsoX5YTO4qFrkcmeA=";
   };
 
   buildInputs = [
@@ -54,5 +54,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.gnu ++ lib.platforms.linux;
     mainProgram = "dvgrab";
+    maintainers = [ lib.maintainers.ryand56 ];
   };
-}
+})
