From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-branchless: un-vendor libgit2 and libz, enable __structuredAttrs
Date: Wed, 07 Oct 2026 23:43:38 +0000
Message-ID: <571541.patch.c8be4318d332@nixpkgs.nixlore.dev>
In-Reply-To: <571541@nixpkgs.nixlore.dev>
References: <571541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571541/commits/c8be4318d332cdb2e795431fa355775be982e2c1
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-branchless/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/gi/git-branchless/package.nix b/pkgs/by-name/gi/git-branchless/package.nix
index 9cf02b75ac7b..9176f5389bb9 100644
--- a/pkgs/by-name/gi/git-branchless/package.nix
+++ b/pkgs/by-name/gi/git-branchless/package.nix
@@ -6,6 +6,8 @@
   openssl,
   pkg-config,
   rustPlatform,
+  libgit2,
+  libz,
   sqlite,
   stdenv,
   versionCheckHook,
@@ -15,6 +17,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-branchless";
   version = "0.11.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "arxanas";
     repo = "git-branchless";
@@ -24,10 +28,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-5uygCOzPNqHjKJfq2LFTfaRT/N++/AY/PwlBJ8j8QwM=";
 
+  env = {
+    LIBGIT2_NO_VENDOR = 1;
+    LIBZ_SYS_STATIC = 0;
+  };
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     ncurses
+    libgit2
+    libz
     openssl
     sqlite
   ];
