From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gcc16: add Darwin patches
Date: Mon, 11 May 2026 16:01:17 +0000
Message-ID: <519065.patch.aa88a8b5dd14@nixpkgs.nixlore.dev>
In-Reply-To: <519065@nixpkgs.nixlore.dev>
References: <519065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519065/commits/aa88a8b5dd14973044d443be0120548b7fbcb65e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/patches/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 439689296aa7..49b12b73cfba 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -121,6 +121,14 @@ optionals noSysDirs (
 # diffs from the Homebrew repo.
 ++ optionals stdenv.targetPlatform.isDarwin (
   {
+    "16" = [
+      # Patches from https://github.com/iains/gcc-16-branch
+      (fetchpatch {
+        name = "gcc-16-darwin-aarch64-support.patch";
+        url = "https://raw.githubusercontent.com/Homebrew/homebrew-core/70e2a9e1d072fa3bc34cf41d97f4b65bede2b01e/Patches/gcc/gcc-16.1.0.diff";
+        hash = "sha256-dXfozKH//TRjAph7hUok7850hOdujTTi/iFM2HFA8fw=";
+      })
+    ];
     "15" = [
       # Patches from https://github.com/iains/gcc-15-branch
       (fetchpatch {
