From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] gcc16: add Darwin patches
Date: Sat, 13 Jun 2026 11:50:20 +0000
Message-ID: <531338.patch.5e2a83fd87a0@nixpkgs.nixlore.dev>
In-Reply-To: <531338@nixpkgs.nixlore.dev>
References: <531338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531338/commits/5e2a83fd87a0a371818e926a8ef3522b95d1d335
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/patches/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 2b79e84a545a..cd96831499ff 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -119,6 +119,18 @@ optionals noSysDirs (
 # diffs from the Homebrew repo.
 ++ optionals targetPlatform.isDarwin (
   {
+    "16" = [
+      # Fix libgcc_s.1.dylib build on Darwin 11+ by not reexporting unwind symbols that don't exist
+      ./15/libgcc-darwin-fix-reexport.patch
+      # Patches from https://github.com/iains/gcc-16-branch
+      (fetchpatch {
+        name = "gcc-16-darwin-aarch64-support.patch";
+        url = "https://raw.githubusercontent.com/Homebrew/homebrew-core/70e2a9e1d072fa3bc34cf41d97f4b65bede2b01e/Patches/gcc/gcc-16.1.0.diff";
+        hash = "sha256-dXfozKH//TRjAph7hUok7850hOdujTTi/iFM2HFA8fw=";
+      })
+      # Fixes detection of Darwin deployment target.
+      ./14/libgcc-darwin-detection.patch
+    ];
     "15" = [
       # Fix libgcc_s.1.dylib build on Darwin 11+ by not reexporting unwind symbols that don't exist
       ./15/libgcc-darwin-fix-reexport.patch
