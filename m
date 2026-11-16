From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.merlin:_5.8_=E2=86=92_5.9.1?=
Date: Mon, 16 Nov 2026 05:56:12 +0000
Message-ID: <588909.patch.7b7322248606@nixpkgs.nixlore.dev>
In-Reply-To: <588909@nixpkgs.nixlore.dev>
References: <588909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588909/commits/7b7322248606991d84315ab7e5cf4eaeef60ab5d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/merlin/4.x.nix | 35 +++++++--------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 4f62dbb80fd6..26aaeae95127 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -17,29 +17,17 @@
   # Each releases of Merlin support a limited range of versions of OCaml.
   version ?
     {
-      "4.12.0" = "4.7-412";
-      "4.12.1" = "4.7-412";
-      "4.13.0" = "4.7.1-413";
-      "4.13.1" = "4.7.1-413";
-      "4.14.0" = "4.19-414";
-      "4.14.1" = "4.19-414";
-      "4.14.2" = "4.19-414";
-      "4.14.3" = "4.19-414";
-      "4.14.4" = "4.19-414";
-      "4.14.5" = "4.19-414";
-      "5.0.0" = "4.14-500";
-      "5.1.0" = "4.17.1-501";
-      "5.1.1" = "4.17.1-501";
-      "5.2.0" = "5.3-502";
-      "5.2.1" = "5.3-502";
-      "5.3.0" = "5.6-503";
-      "5.4.0" = "5.7.1-504";
-      "5.4.1" = "5.7.1-504";
-      "5.5.0" = "5.8-505";
-      "5.5.1" = "5.8-505";
-      "5.5.2" = "5.8-505";
+      "4.12" = "4.7-412";
+      "4.13" = "4.7.1-413";
+      "4.14" = "4.19-414";
+      "5.0" = "4.14-500";
+      "5.1" = "4.17.1-501";
+      "5.2" = "5.3-502";
+      "5.3" = "5.6-503";
+      "5.4" = "5.7.1-504";
+      "5.5" = "5.9.1-505";
     }
-    ."${ocaml.version}",
+    ."${lib.versions.majorMinor ocaml.version}",
 }:
 
 let
@@ -59,6 +47,7 @@ let
     "5.6-504" = "sha256-gtZIpBgNbVqjoIMhjii/GX9OnxR4hN6TArtoEa2Yt38=";
     "5.7.1-504" = "sha256-E5sHPPkUs4tyXFT3W4tkL2VMNJjQpLqM+oMf8CqJcNU=";
     "5.8-505" = "sha256-VkLN6EhqhKrZj6XFkLcOjcxgdNf72zubjEayxbQvZTs=";
+    "5.9.1-505" = "sha256-z5LKc1QMHU3SZaCq2/SlD27iTVHIXMvdy2HoEda/REA=";
   };
 
 in
@@ -69,7 +58,7 @@ buildDunePackage {
 
   src = fetchurl {
     url = "https://github.com/ocaml/merlin/releases/download/v${version}/merlin-${version}.tbz";
-    sha256 = hashes."${version}";
+    hash = hashes."${version}";
   };
 
   patches =
