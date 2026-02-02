From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] sks: fix on static
Date: Mon, 02 Feb 2026 01:31:16 +0000
Message-ID: <486114.patch.9230e29dbc1a@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/9230e29dbc1a83ad68ed90d0425a2e71c14f4c04
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sks/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sk/sks/package.nix b/pkgs/by-name/sk/sks/package.nix
index 75c6fcccd034..add658800aaa 100644
--- a/pkgs/by-name/sk/sks/package.nix
+++ b/pkgs/by-name/sk/sks/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  pkgsHostHost,
   ocaml-ng,
   perl,
   zlib,
@@ -39,11 +40,23 @@ stdenv.mkDerivation (finalAttrs: {
     "webSamples"
   ];
 
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    perl
-  ];
+  nativeBuildInputs =
+    # use static -> static ocaml because dynamic -> static ocaml doesn't compile
+    (
+      if stdenv.hostPlatform.isStatic then
+        [
+          pkgsHostHost.ocaml-ng.ocamlPackages_4_12.ocaml
+          pkgsHostHost.ocaml-ng.ocamlPackages_4_12.findlib
+        ]
+      else
+        [
+          ocaml
+          findlib
+        ]
+    )
+    ++ [
+      perl
+    ];
   buildInputs = [
     zlib
     db
