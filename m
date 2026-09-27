From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] frama-c: refer to the dev output of OCaml libraries
Date: Sun, 27 Sep 2026 07:22:39 +0000
Message-ID: <567354.patch.b9dbf1ce22ce@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/b9dbf1ce22ce332ffa7e4e7fe48bfee6289c4f58
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml libraries may live in the dev output of their package.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/fr/frama-c/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frama-c/package.nix b/pkgs/by-name/fr/frama-c/package.nix
index cc86c5a66bac..e1c09f9135fc 100644
--- a/pkgs/by-name/fr/frama-c/package.nix
+++ b/pkgs/by-name/fr/frama-c/package.nix
@@ -104,7 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
           apron.dev
         ];
 
-      ocamlPath = lib.makeSearchPath "/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib" runtimeDeps;
+      ocamlPath =
+        lib.makeSearchPathOutput "dev" "/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib"
+          runtimeDeps;
     in
     ''
       wrapProgram $out/bin/frama-c \
