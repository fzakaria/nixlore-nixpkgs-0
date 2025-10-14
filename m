From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/43] ocamlPackages.xtmpl_ppx: fix for OCaml 5.4
Date: Tue, 14 Oct 2025 04:44:25 +0000
Message-ID: <451864.patch.1e55f8db3213@nixpkgs.nixlore.dev>
In-Reply-To: <451864@nixpkgs.nixlore.dev>
References: <451864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451864/commits/1e55f8db32136bc8c286245bf5aeecacc8d1e741
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/xtmpl/ppx.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/ocaml-modules/xtmpl/ppx.nix b/pkgs/development/ocaml-modules/xtmpl/ppx.nix
index 3206c31bac17..749a83bb6201 100644
--- a/pkgs/development/ocaml-modules/xtmpl/ppx.nix
+++ b/pkgs/development/ocaml-modules/xtmpl/ppx.nix
@@ -9,6 +9,12 @@ buildDunePackage {
 
   inherit (xtmpl) src version;
 
+  # Fix for ppxlib ≥ 0.37
+  postPatch = ''
+    substituteInPlace ppx/ppx_xtmpl.ml --replace-fail 'Parse.longident b' \
+      'Astlib.Longident.parse s'
+  '';
+
   buildInputs = [
     ppxlib
     xtmpl
