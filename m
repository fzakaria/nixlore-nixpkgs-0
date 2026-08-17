From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chawan: 0.3.3 -> 0.4.4
Date: Mon, 17 Aug 2026 06:21:40 +0000
Message-ID: <553535.patch.536a89022d11@nixpkgs.nixlore.dev>
In-Reply-To: <553535@nixpkgs.nixlore.dev>
References: <553535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553535/commits/536a89022d11f025125f217989666a0b16aaa06e
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the MakeFile, Build target `chac` will write its cache to $HOME.
Added `preBuild` as build needs to alias HOME to $TMPDIR as $HOME as $HOME istelf is immutable in nix sandbox
---
 pkgs/by-name/ch/chawan/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index 34f5779cb13f..e25bf72f9c50 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chawan";
-  version = "0.3.3";
+  version = "0.4.4";
 
   src = fetchFromSourcehut {
     owner = "~bptato";
     repo = "chawan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GVDh94pgdMlwHMyqtT8q2yM+rwioodBYQfA+AOZ/CsU=";
+    hash = "sha256-4MrJoBNQ4Sbx02/Cl/JdTux5UUu8ioSwRNvDxCH6gcY=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     libssh2
   ];
 
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
   buildFlags = [
     "all"
   ];
