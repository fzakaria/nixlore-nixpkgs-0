From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-index: add versionCheckHook test
Date: Sun, 05 Apr 2026 20:34:07 +0000
Message-ID: <507059.patch.60cdbd5a7110@nixpkgs.nixlore.dev>
In-Reply-To: <507059@nixpkgs.nixlore.dev>
References: <507059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507059/commits/60cdbd5a71109497dedf5ead98a4c83829cb6225
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-index-unwrapped/package.nix | 4 ++++
 pkgs/by-name/ni/nix-index/package.nix           | 8 +++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-index-unwrapped/package.nix b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
index 2738ea4dd735..9a22bd3cf401 100644
--- a/pkgs/by-name/ni/nix-index-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
@@ -6,6 +6,7 @@
   openssl,
   curl,
   sqlite,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,6 +38,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm555 command-not-found.nu -t $out/etc/profile.d
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Files database for nixpkgs";
     homepage = "https://github.com/nix-community/nix-index";
diff --git a/pkgs/by-name/ni/nix-index/package.nix b/pkgs/by-name/ni/nix-index/package.nix
index 7e11396574df..d5c64da3068d 100644
--- a/pkgs/by-name/ni/nix-index/package.nix
+++ b/pkgs/by-name/ni/nix-index/package.nix
@@ -4,6 +4,7 @@
   nix-index-unwrapped,
   makeWrapper,
   nix,
+  versionCheckHook,
 }:
 
 symlinkJoin {
@@ -11,10 +12,15 @@ symlinkJoin {
 
   paths = [ nix-index-unwrapped ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    versionCheckHook
+  ];
 
   postBuild = ''
     wrapProgram $out/bin/nix-index \
       --prefix PATH : ${lib.makeBinPath [ nix ]}
+
+    versionCheckHook
   '';
 }
