From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminusdb: use installShellFiles and add man page
Date: Sun, 25 Jan 2026 17:20:31 +0000
Message-ID: <483696.patch.14142805c495@nixpkgs.nixlore.dev>
In-Reply-To: <483696@nixpkgs.nixlore.dev>
References: <483696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483696/commits/14142805c495dc9d63cf24cc6cfddb2399045312
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminusdb/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
index bcf7985700bb..aff90b470905 100644
--- a/pkgs/by-name/te/terminusdb/package.nix
+++ b/pkgs/by-name/te/terminusdb/package.nix
@@ -14,6 +14,7 @@
   pkg-config,
   callPackage,
   applyPatches,
+  installShellFiles,
 }:
 let
   tusVersion = "0.0.16";
@@ -109,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
       bindgenHook # provides libclang
     ])
     cargo
+    installShellFiles
     protobuf
     swi-prologWithDeps
   ];
@@ -153,7 +155,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dm755 terminusdb -t $out/bin
+    installBin terminusdb
+    installManPage $src/docs/terminusdb.1
     runHook postInstall
   '';
 
