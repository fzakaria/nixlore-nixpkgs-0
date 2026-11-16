From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.caqti-eio: fix compatibility with eio 1.7
Date: Mon, 16 Nov 2026 18:28:59 +0000
Message-ID: <589117.patch.b9c4a870cfae@nixpkgs.nixlore.dev>
In-Reply-To: <589117@nixpkgs.nixlore.dev>
References: <589117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589117/commits/b9c4a870cfae44e3938a6227d859565918c49dc4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/caqti/eio.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/ocaml-modules/caqti/eio.nix b/pkgs/development/ocaml-modules/caqti/eio.nix
index 4290da755539..40f28a51f1ca 100644
--- a/pkgs/development/ocaml-modules/caqti/eio.nix
+++ b/pkgs/development/ocaml-modules/caqti/eio.nix
@@ -1,5 +1,6 @@
 {
   buildDunePackage,
+  fetchpatch2,
   caqti,
   logs,
   eio,
@@ -11,6 +12,15 @@ buildDunePackage {
 
   minimalOCamlVersion = "5.1";
 
+  patches = [
+    # Remove once https://github.com/paurkedal/ocaml-caqti/pull/151 is merged
+    (fetchpatch2 {
+      name = "caqti-eio-1.7-compat.patch";
+      url = "https://github.com/paurkedal/ocaml-caqti/commit/50ba7c794b211c2bfdeae31c4c0aa00a19759fc9.patch?full_index=1";
+      hash = "sha256-nq15lCmifDC3k9Gm+A0QheG4uu2P+wNdLrJNz6Y5KG0=";
+    })
+  ];
+
   propagatedBuildInputs = [
     caqti
     logs
