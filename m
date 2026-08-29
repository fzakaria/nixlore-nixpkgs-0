From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flightgear: 2024.1.6 -> 2024.1.7
Date: Sat, 29 Aug 2026 18:53:08 +0000
Message-ID: <557782.patch.ee3fab7a9e59@nixpkgs.nixlore.dev>
In-Reply-To: <557782@nixpkgs.nixlore.dev>
References: <557782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557782/commits/ee3fab7a9e598c49933857f6aa5e10b3f7309341
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.flightgear.org/download/releases/2024-1-7
---
 pkgs/by-name/fl/flightgear/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 54b5589bb7dc..f6205dbf096a 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -39,13 +39,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flightgear";
-  version = "2024.1.6";
+  version = "2024.1.7";
 
   src = fetchFromGitLab {
     owner = "flightgear";
     repo = "flightgear";
     tag = finalAttrs.version;
-    hash = "sha256-unYP8q7IvNwjLHTmm/38gauCPxr3+ZFcsD5rY6BEzno=";
+    hash = "sha256-XboJDhFGvtht1ECFabrsXOUORY4zlawqMyHmH1QjImA=";
   };
 
   nativeBuildInputs = [
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
         owner = "flightgear";
         repo = "fgdata";
         tag = finalAttrs.version;
-        hash = "sha256-B7WCEMrHtSW4Yk2HM+ZjgKt5GeQrSmvxKITqAYXKSuw=";
+        hash = "sha256-8MeQ/zbumwMMWEWs36ywkVJxjIBbCq5dA69GhpSXvv4=";
       };
 
       dontUnpack = true;
@@ -133,7 +133,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "A free and highly sophisticated flight simulator";
     homepage = "https://www.flightgear.org/";
-    changelog = "https://www.flightgear.org/download/releases/2024-1-5"; # TODO: Use finalattrs when back on stable tracking
+    changelog = "https://www.flightgear.org/download/releases/${
+      builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }";
     maintainers = with lib.maintainers; [
       raskin
       kirillrdy
