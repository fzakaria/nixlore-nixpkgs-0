From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] breitbandmessung: drop `x86_64-darwin` support
Date: Wed, 15 Jul 2026 07:56:33 +0000
Message-ID: <542144.patch.c1ad8d3b278c@nixpkgs.nixlore.dev>
In-Reply-To: <542144@nixpkgs.nixlore.dev>
References: <542144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542144/commits/c1ad8d3b278c368d6ecea30e921f467054982837
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breitbandmessung/package.nix | 9 +++------
 pkgs/by-name/br/breitbandmessung/sources.nix | 2 +-
 pkgs/by-name/br/breitbandmessung/update.sh   | 2 +-
 3 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/br/breitbandmessung/package.nix b/pkgs/by-name/br/breitbandmessung/package.nix
index 9b8e37db0735..a696d13904a1 100644
--- a/pkgs/by-name/br/breitbandmessung/package.nix
+++ b/pkgs/by-name/br/breitbandmessung/package.nix
@@ -18,7 +18,7 @@ let
   sources = import ./sources.nix;
 
   systemArgs =
-    rec {
+    {
       x86_64-linux = {
         src = fetchurl sources.x86_64-linux;
 
@@ -57,8 +57,8 @@ let
         '';
       };
 
-      x86_64-darwin = {
-        src = fetchurl sources.x86_64-darwin;
+      aarch64-darwin = {
+        src = fetchurl sources.aarch64-darwin;
 
         nativeBuildInputs = [ undmg ];
 
@@ -74,8 +74,6 @@ let
           runHook postInstall
         '';
       };
-
-      aarch64-darwin = x86_64-darwin;
     }
     .${system} or {
       src = throw "Unsupported system: ${system}";
@@ -97,7 +95,6 @@ stdenv.mkDerivation (
       maintainers = with lib.maintainers; [ b4dm4n ];
       platforms = [
         "x86_64-linux"
-        "x86_64-darwin"
         "aarch64-darwin"
       ];
     };
diff --git a/pkgs/by-name/br/breitbandmessung/sources.nix b/pkgs/by-name/br/breitbandmessung/sources.nix
index cb27fc7b61c6..48d21c728e1a 100644
--- a/pkgs/by-name/br/breitbandmessung/sources.nix
+++ b/pkgs/by-name/br/breitbandmessung/sources.nix
@@ -4,7 +4,7 @@
     url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.11.0-linux.deb";
     sha256 = "sha256-kNuR+zcKEdZ9p0HEajmFQ3TIUz1z2Ao098QNCK6x5lg=";
   };
-  x86_64-darwin = {
+  aarch64-darwin = {
     url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.11.0-mac.dmg";
     sha256 = "sha256-pKI4Kg4ngXYzyZnzmlijIxmzoCKshdQao1v9JWaAV50=";
   };
diff --git a/pkgs/by-name/br/breitbandmessung/update.sh b/pkgs/by-name/br/breitbandmessung/update.sh
index da982adf933b..88dc7b6e2b36 100755
--- a/pkgs/by-name/br/breitbandmessung/update.sh
+++ b/pkgs/by-name/br/breitbandmessung/update.sh
@@ -20,7 +20,7 @@ if [[ $current != $latest ]]; then
     url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-linux.deb";
     sha256 = "${linux_hash}";
   };
-  x86_64-darwin = {
+  aarch64-darwin = {
     url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-${latest}-mac.dmg";
     sha256 = "${darwin_hash}";
   };
