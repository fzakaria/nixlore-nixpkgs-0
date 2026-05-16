From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] acgtk: add nix-update script
Date: Sat, 16 May 2026 13:40:34 +0000
Message-ID: <520924.patch.04c0f1f9f23c@nixpkgs.nixlore.dev>
In-Reply-To: <520924@nixpkgs.nixlore.dev>
References: <520924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520924/commits/04c0f1f9f23cf64549d29035339f249ca10bbe8e
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acgtk/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/acgtk/package.nix b/pkgs/by-name/ac/acgtk/package.nix
index f2b10fb687cb..b5193725704c 100644
--- a/pkgs/by-name/ac/acgtk/package.nix
+++ b/pkgs/by-name/ac/acgtk/package.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   ocamlPackages,
   dune,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
@@ -54,6 +54,13 @@ stdenv.mkDerivation {
     dune install -p acgtk --prefix $out --libdir $OCAMLFIND_DESTDIR
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^release-(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
   meta = {
     homepage = "https://acg.loria.fr/";
     description = "Toolkit for developing ACG signatures and lexicon";
