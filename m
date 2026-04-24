From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartan: use llvmPackages_20
Date: Fri, 24 Apr 2026 20:41:30 +0000
Message-ID: <513177.patch.12be108473e5@nixpkgs.nixlore.dev>
In-Reply-To: <513177@nixpkgs.nixlore.dev>
References: <513177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513177/commits/12be108473e588bd6bfab28aefcc76383c59ba51
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tartan/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tartan/package.nix b/pkgs/by-name/ta/tartan/package.nix
index ba1bfcb20ee1..dbe20491888a 100644
--- a/pkgs/by-name/ta/tartan/package.nix
+++ b/pkgs/by-name/ta/tartan/package.nix
@@ -5,7 +5,7 @@
   meson,
   ninja,
   pkg-config,
-  llvmPackages,
+  llvmPackages_20,
   gobject-introspection,
   glib,
   unstableGitUpdater,
@@ -32,8 +32,9 @@ stdenv.mkDerivation {
   buildInputs = [
     gobject-introspection
     glib
-    llvmPackages.libclang
-    llvmPackages.libllvm
+    # https://gitlab.freedesktop.org/tartan/tartan/-/merge_requests/29
+    llvmPackages_20.libclang
+    llvmPackages_20.libllvm
   ];
 
   passthru = {
