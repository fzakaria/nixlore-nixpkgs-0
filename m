From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ocamlPackages.semaphore-compat: small cleaning
Date: Sat, 29 Nov 2025 22:29:36 +0000
Message-ID: <466407.patch.7c46b3ed8a22@nixpkgs.nixlore.dev>
In-Reply-To: <466407@nixpkgs.nixlore.dev>
References: <466407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466407/commits/7c46b3ed8a224f730968e8ae33db1cbd8c4937a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6bfa08651eeb9752ef382bf31bfd53ecd847c7c2)
---
 .../ocaml-modules/semaphore-compat/default.nix   | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/semaphore-compat/default.nix b/pkgs/development/ocaml-modules/semaphore-compat/default.nix
index 10d91afe8d27..cafa646e5b72 100644
--- a/pkgs/development/ocaml-modules/semaphore-compat/default.nix
+++ b/pkgs/development/ocaml-modules/semaphore-compat/default.nix
@@ -4,24 +4,22 @@
   fetchurl,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "semaphore-compat";
   version = "1.0.2";
 
   src = fetchurl {
-    url = "https://github.com/mirage/semaphore-compat/releases/download/${version}/semaphore-compat-${version}.tbz";
-    sha256 = "sha256-4CnZ2vX17IPpnlA7CNeuxZEKfA5HFoeQvwH0tCKNRnY=";
+    url = "https://github.com/mirage/semaphore-compat/releases/download/${finalAttrs.version}/semaphore-compat-${finalAttrs.version}.tbz";
+    hash = "sha256-4CnZ2vX17IPpnlA7CNeuxZEKfA5HFoeQvwH0tCKNRnY=";
   };
 
-  useDune2 = true;
-
-  meta = with lib; {
+  meta = {
     description = "Compatibility Semaphore module";
     homepage = "https://github.com/mirage/semaphore-compat";
-    license = with licenses; [
+    license = with lib.licenses; [
       lgpl21Plus
       ocamlLgplLinkingException
     ];
-    maintainers = [ maintainers.sternenseemann ];
+    maintainers = [ lib.maintainers.sternenseemann ];
   };
-}
+})
