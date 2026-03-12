From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] melos: use finallAttrs instead of let in
Date: Thu, 12 Mar 2026 15:59:49 +0000
Message-ID: <499297.patch.60c16a62a23c@nixpkgs.nixlore.dev>
In-Reply-To: <499297@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297/commits/60c16a62a23c0adca67a6a6b61fafe7dedf85fd7
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melos/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
index 6aad5b405e11..f4b062bc4d72 100644
--- a/pkgs/by-name/me/melos/package.nix
+++ b/pkgs/by-name/me/melos/package.nix
@@ -3,18 +3,15 @@
   fetchFromGitHub,
   buildDartApplication,
 }:
-let
+buildDartApplication (finalAttrs: {
+  pname = "melos";
   version = "7.3.0";
   src = fetchFromGitHub {
     owner = "invertase";
     repo = "melos";
-    tag = "melos-v${version}";
+    tag = "melos-v${finalAttrs.version}";
     hash = "sha256-XTEhH8F54BoXJ1QNhUIZszHQoDwP0Za1LPQ6Dv9sR08=";
   };
-in
-buildDartApplication {
-  pname = "melos";
-  inherit version src;
 
   patches = [
     # Patch melos entrypoint to bypass cli_launcher which throws because it does not find melos in the "classic" folders eg : .dart_tool or pub cache.
@@ -41,4 +38,4 @@ buildDartApplication {
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.eymeric ];
   };
-}
+})
