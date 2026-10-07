From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-absorb: un-vendor libgit2 and libz, enable __structuredAttrs
Date: Wed, 07 Oct 2026 23:32:23 +0000
Message-ID: <571537.patch.16f7cf2ea143@nixpkgs.nixlore.dev>
In-Reply-To: <571537@nixpkgs.nixlore.dev>
References: <571537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571537/commits/16f7cf2ea143c961cbe291266b390e6d3483b5ae
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-absorb/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/gi/git-absorb/package.nix b/pkgs/by-name/gi/git-absorb/package.nix
index e2cc2d6c46df..6aeda4aef0f2 100644
--- a/pkgs/by-name/gi/git-absorb/package.nix
+++ b/pkgs/by-name/gi/git-absorb/package.nix
@@ -7,12 +7,17 @@
   rustPlatform,
   installShellFiles,
   which,
+  pkg-config,
+  libgit2,
+  libz,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-absorb";
   version = "0.9.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tummychow";
     repo = "git-absorb";
@@ -28,8 +33,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-8uCXk5bXn/x4QXbGOROGlWYMSqIv+/7dBGZKbYkLfF4=";
 
+  env = {
+    LIBGIT2_NO_VENDOR = 1;
+    LIBZ_SYS_STATIC = 0;
+  };
+
   nativeCheckInputs = [
     gitMinimal
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    libz
   ];
 
   postInstall = ''
