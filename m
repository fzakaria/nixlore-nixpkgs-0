From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] coq.withPackages: refer to the dev output of OCaml libraries
Date: Sun, 27 Sep 2026 07:22:37 +0000
Message-ID: <567354.patch.1b17ee02a3a8@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/1b17ee02a3a84ab77e6cb477d811e6f8a36e9b7f
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml libraries may live in the dev output of their package.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/applications/science/logic/coq/with-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/coq/with-packages.nix b/pkgs/applications/science/logic/coq/with-packages.nix
index 64a85328b15a..8e8df9d762ea 100644
--- a/pkgs/applications/science/logic/coq/with-packages.nix
+++ b/pkgs/applications/science/logic/coq/with-packages.nix
@@ -24,9 +24,9 @@ let
 
   coqPath = lib.makeSearchPath "/lib/coq/${rocq-version}/user-contrib" allPackages;
 
-  ocamlPath = lib.makeSearchPath "/lib/ocaml/${coq.ocamlPackages.ocaml.version}/site-lib" (
-    [ coq.ocamlPackages.findlib ] ++ allPackages
-  );
+  ocamlPath =
+    lib.makeSearchPathOutput "dev" "/lib/ocaml/${coq.ocamlPackages.ocaml.version}/site-lib"
+      ([ coq.ocamlPackages.findlib ] ++ allPackages);
 
   pathEnvVar = if isRocq then "ROCQPATH" else "COQPATH";
 in
