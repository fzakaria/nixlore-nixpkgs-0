From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golem: fix missing build inputs
Date: Sun, 15 Nov 2026 06:07:30 +0000
Message-ID: <588485.patch.751ec3eadca4@nixpkgs.nixlore.dev>
In-Reply-To: <588485@nixpkgs.nixlore.dev>
References: <588485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588485/commits/751ec3eadca422e6b63dc8b402db93509f218bfb
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golem/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
index c6adc6dd1dfb..75129dcc06b2 100644
--- a/pkgs/by-name/go/golem/package.nix
+++ b/pkgs/by-name/go/golem/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
   writeShellScriptBin,
@@ -11,7 +10,10 @@
 
   # buildInputs
   fontconfig,
+  libgit2,
   openssl,
+  sqlite,
+  zstd,
 
   redis,
   versionCheckHook,
@@ -52,7 +54,10 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     fontconfig
+    libgit2
     (lib.getDev openssl)
+    sqlite
+    zstd
   ];
 
   cargoHash = "sha256-MmMaeRA+4W78UBtj0G3UW2IgLJW1R5FrrvyGqU/YoCc=";
