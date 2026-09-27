From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] frama-c: refer to the dev output of OCaml libraries
Date: Sun, 27 Sep 2026 09:38:08 +0000
Message-ID: <567406.patch.f8a579404019@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/f8a579404019706e877e6453949dad7357d7f959
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml libraries may live in the dev output of their package.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/by-name/fr/frama-c/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frama-c/package.nix b/pkgs/by-name/fr/frama-c/package.nix
index b117846c8438..e95a88145bf4 100644
--- a/pkgs/by-name/fr/frama-c/package.nix
+++ b/pkgs/by-name/fr/frama-c/package.nix
@@ -103,7 +103,9 @@ stdenv.mkDerivation (finalAttrs: {
           apron.dev
         ];
 
-      ocamlPath = lib.makeSearchPath "/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib" runtimeDeps;
+      ocamlPath =
+        lib.makeSearchPathOutput "dev" "/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib"
+          runtimeDeps;
     in
     ''
       wrapProgram $out/bin/frama-c \
