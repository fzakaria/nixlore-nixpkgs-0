From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpsolve: various improvements
Date: Tue, 12 May 2026 01:40:24 +0000
Message-ID: <519219.patch.53ca91192698@nixpkgs.nixlore.dev>
In-Reply-To: <519219@nixpkgs.nixlore.dev>
References: <519219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519219/commits/53ca91192698b36bf978c4901b55bb9e8de7ea08
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpsolve/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mp/mpsolve/package.nix b/pkgs/by-name/mp/mpsolve/package.nix
index 441b33a32478..1ea5a0888f5d 100644
--- a/pkgs/by-name/mp/mpsolve/package.nix
+++ b/pkgs/by-name/mp/mpsolve/package.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "mpsolve";
   version = "3.2.2";
 
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
   src = fetchFromGitHub {
     owner = "robol";
     repo = "MPSolve";
@@ -32,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
     bison
@@ -46,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.qtbase
   ];
 
+  enableParallelBuilding = true;
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
