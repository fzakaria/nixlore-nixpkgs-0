From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ocamlPackages.odoc: split into multiple outputs
Date: Wed, 02 Sep 2026 05:18:26 +0000
Message-ID: <559002.patch.dc0a9a19637d@nixpkgs.nixlore.dev>
In-Reply-To: <559002@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002/commits/dc0a9a19637dce7ed024595be3337fe899337b8f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/odoc/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/ocaml-modules/odoc/default.nix b/pkgs/development/ocaml-modules/odoc/default.nix
index 3c5cbc624a0b..cd377738a9c7 100644
--- a/pkgs/development/ocaml-modules/odoc/default.nix
+++ b/pkgs/development/ocaml-modules/odoc/default.nix
@@ -55,6 +55,18 @@ buildDunePackage (self: {
     patchShebangs test
   '';
 
+  outputs = [
+    "bin"
+    "lib"
+    "out"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    dune install --prefix=$bin --libdir=$lib/lib/ocaml/${ocaml.version}/site-lib odoc
+    runHook postInstall
+  '';
+
   meta = {
     description = "Documentation generator for OCaml";
     mainProgram = "odoc";
