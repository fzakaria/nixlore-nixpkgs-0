From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Sun, 21 Jun 2026 21:54:03 +0000
Message-ID: <534051.patch.b3b92a52b4e0@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051/commits/b3b92a52b4e0eaada98f4edd925bc038c15bb17c
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add `dontStripOCamlReferences` and `stripOCamlReferences`
to setup hooks
---
 pkgs/development/tools/ocaml/findlib/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index 6864132d99c3..2b970cbdbb26 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -5,6 +5,7 @@
   ncurses,
   ocaml,
   writeText,
+  removeReferencesTo,
 }:
 
 stdenv.mkDerivation rec {
@@ -73,6 +74,10 @@ stdenv.mkDerivation rec {
         exit 1
       fi
     }
+    stripOCamlReferences () {
+      if [[ -n "''${dontStripOCamlReferences-}" || ! -d "$prefix" ]]; then return; fi
+      find "$prefix" -type f -name '*.cmt*' -exec ${removeReferencesTo}/bin/remove-references-to -t ${ocaml} {} +
+    }
 
     # run for every buildInput
     addEnvHooks "$targetOffset" addOCamlPath
@@ -80,6 +85,8 @@ stdenv.mkDerivation rec {
     preInstallHooks+=(createOcamlDestDir)
     # run even in nix-shell, and even without buildInputs
     addEnvHooks "$hostOffset" exportOcamlDestDir
+    # nuke compiler paths from bin-annot files
+    fixupOutputHooks+=(stripOCamlReferences)
     # runs after all calls to addOCamlPath
     if [[ -z "''${dontDetectOcamlConflicts-}" ]]; then
       postHooks+=("detectOcamlConflicts")
