From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] acgtk: fix darwin build
Date: Sat, 16 May 2026 13:40:35 +0000
Message-ID: <520924.patch.a3c82f5afd0f@nixpkgs.nixlore.dev>
In-Reply-To: <520924@nixpkgs.nixlore.dev>
References: <520924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520924/commits/a3c82f5afd0f51a817d3c6f3a55f9103a1e1c90d
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- provide a writable home directory during the build for caching
- provide codesign tools on darwin
---
 pkgs/by-name/ac/acgtk/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ac/acgtk/package.nix b/pkgs/by-name/ac/acgtk/package.nix
index b5193725704c..fd886d2ce58f 100644
--- a/pkgs/by-name/ac/acgtk/package.nix
+++ b/pkgs/by-name/ac/acgtk/package.nix
@@ -3,8 +3,10 @@
   stdenv,
   fetchFromGitLab,
   ocamlPackages,
+  darwin,
   dune,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation {
@@ -22,12 +24,16 @@ stdenv.mkDerivation {
 
   strictDeps = true;
 
-  nativeBuildInputs = with ocamlPackages; [
-    dune
-    findlib
-    menhir
-    ocaml
-  ];
+  nativeBuildInputs =
+    with ocamlPackages;
+    [
+      dune
+      findlib
+      menhir
+      ocaml
+      writableTmpDirAsHomeHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];
 
   buildInputs = with ocamlPackages; [
     ansiterminal
