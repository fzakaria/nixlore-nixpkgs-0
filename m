From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] partclone: modernise
Date: Fri, 13 Nov 2026 11:15:26 +0000
Message-ID: <587614.patch.1ed99445cc82@nixpkgs.nixlore.dev>
In-Reply-To: <587614@nixpkgs.nixlore.dev>
References: <587614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587614/commits/1ed99445cc82ca5f96742e03aea7cfe30db8345e
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/partclone/package.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pa/partclone/package.nix b/pkgs/by-name/pa/partclone/package.nix
index c6c53432d8ae..4e1569f98b55 100644
--- a/pkgs/by-name/pa/partclone/package.nix
+++ b/pkgs/by-name/pa/partclone/package.nix
@@ -17,12 +17,17 @@
   xxhash,
   zlib,
   zstd,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "partclone";
   version = "0.3.53";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "Thomas-Tsai";
     repo = "partclone";
@@ -49,17 +54,16 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    e2fsprogs
-    liburcu
-    libuuid
-    stdenv.cc.libc
-    nilfs-utils
-    ntfs3g
     openssl
     xxhash
     zlib
     zstd
-    (lib.getOutput "static" stdenv.cc.libc)
+    liburcu
+    libuuid
+
+    e2fsprogs
+    ntfs3g
+    nilfs-utils
   ];
 
   configureFlags = [
@@ -77,6 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # partclone has many executables, however testing one should be enough
+  versionCheckProgram = "${placeholder "out"}/bin/partclone.chkimg";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Utilities to save and restore used blocks on a partition";
     longDescription = ''
