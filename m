From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.smtml: add combined smtml, owi updateScript
Date: Tue, 17 Feb 2026 13:56:39 +0000
Message-ID: <491398.patch.99a283102e1c@nixpkgs.nixlore.dev>
In-Reply-To: <491398@nixpkgs.nixlore.dev>
References: <491398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491398/commits/99a283102e1c0fd08fb96d7210f019ba295356a3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to keep these packages in sync in order to build correctly.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/ocaml-modules/smtml/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
index 72ea1a635acd..02e43d3e0f49 100644
--- a/pkgs/development/ocaml-modules/smtml/default.nix
+++ b/pkgs/development/ocaml-modules/smtml/default.nix
@@ -23,6 +23,8 @@
   zarith,
   mdx,
   ounit2,
+  _experimental-update-script-combinators,
+  nix-update-script,
 }:
 
 buildDunePackage (finalAttrs: {
@@ -79,6 +81,18 @@ buildDunePackage (finalAttrs: {
       || stdenv.hostPlatform.isDarwin
     );
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script {
+      attrPath = "ocamlPackages.smtml";
+    })
+    (nix-update-script {
+      attrPath = "owi";
+      extraArgs = [
+        "--version=branch=main"
+      ];
+    })
+  ];
+
   meta = {
     description = "SMT solver frontend for OCaml";
     homepage = "https://formalsec.github.io/smtml/smtml/";
