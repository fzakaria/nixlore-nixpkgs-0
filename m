From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.licomp-oslc-handbook: fix darwin build
Date: Tue, 28 Jul 2026 15:18:34 +0000
Message-ID: <546728.patch.596e02ac7975@nixpkgs.nixlore.dev>
In-Reply-To: <546728@nixpkgs.nixlore.dev>
References: <546728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546728/commits/596e02ac797508df1bb06e54ce3dec45ca69295e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../licomp-oslc-handbook/default.nix            | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/licomp-oslc-handbook/default.nix b/pkgs/development/python-modules/licomp-oslc-handbook/default.nix
index ddc265f9bf1a..b1bb09dc8238 100644
--- a/pkgs/development/python-modules/licomp-oslc-handbook/default.nix
+++ b/pkgs/development/python-modules/licomp-oslc-handbook/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -24,12 +25,13 @@ buildPythonPackage (finalAttrs: {
     owner = "hesa";
     repo = "licomp-oslc-handbook";
     tag = finalAttrs.version;
-    hash = "sha256-cE3X7oT5Xg1W9lAMLJCYE6qRqrrXpVGLfBp18ynUYLE=";
-    postFetch = ''
-      # conflicts with `licenses` on Darwin, thus producing a different source
-      # hash.
-      mv $out/LICENSES $out/LICENSES_
-    '';
+    hash =
+      # Darwin's case-insensitive filesystem produces a different source hash,
+      # given a conflict with `licenses` and `LICENSES`
+      if stdenv.hostPlatform.isDarwin then
+        "sha256-Y01AHnaXWIwqWVS1/QTrGrOqy0ejYC1wwJZ+q2+y0yc="
+      else
+        "sha256-cgvwFwKlClEPfj9DWvxdBFpnYpdhdXBPsM+qPXxb+SE=";
   };
 
   build-system = [
@@ -60,8 +62,5 @@ buildPythonPackage (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ eljamm ];
     teams = with lib.teams; [ ngi ];
-    # TODO: remove when this is resolved:
-    # https://github.com/hesa/licomp-oslc-handbook/issues/4
-    badPlatforms = lib.platforms.darwin;
   };
 })
