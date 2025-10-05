From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: 4.11.3 -> 4.12.1
Date: Sun, 05 Oct 2025 05:46:34 +0000
Message-ID: <448742.patch.21c901ab05a8@nixpkgs.nixlore.dev>
In-Reply-To: <448742@nixpkgs.nixlore.dev>
References: <448742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448742/commits/21c901ab05a8c0df8a0f755dd1713339c11503fa
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ccache.dev/releasenotes.html#_ccache_4_12_1
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/cc/ccache/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index d38e8e92463b..854022c69459 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ccache";
-  version = "4.11.3";
+  version = "4.12.1";
 
   src = fetchFromGitHub {
     owner = "ccache";
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
         exit 1
       fi
     '';
-    hash = "sha256-w41e73Zh5HhYhgLPtaaSiJ48BklBNtnK9S859tol5wc=";
+    hash = "sha256-EfX5cLb23VpRbImXTfOTS+dHq6UTd6ecuPWdmz4nLDs=";
   };
 
   outputs = [
@@ -61,6 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    patchShebangs --build test/fake-compilers
+  '';
+
   strictDeps = true;
 
   nativeBuildInputs = [
