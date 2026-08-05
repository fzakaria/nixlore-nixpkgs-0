From: "ShouviT" <showhy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwarfs: 0.14.0 -> 0.15.6
Date: Wed, 05 Aug 2026 22:24:22 +0000
Message-ID: <549694.patch.05311a357fda@nixpkgs.nixlore.dev>
In-Reply-To: <549694@nixpkgs.nixlore.dev>
References: <549694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549694/commits/05311a357fdaaefbe6a8f68d161dbf620e9606e3
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwarfs/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dw/dwarfs/package.nix b/pkgs/by-name/dw/dwarfs/package.nix
index f28206e12998..e3815e44fa18 100644
--- a/pkgs/by-name/dw/dwarfs/package.nix
+++ b/pkgs/by-name/dw/dwarfs/package.nix
@@ -33,14 +33,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dwarfs";
-  version = "0.14.0";
+  version = "0.15.6";
 
   src = fetchFromGitHub {
     owner = "mhx";
     repo = "dwarfs";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-4Ec1AqumTSPZpPEi528OaO3bOU1Soc8ZHuuKXIDvCUA=";
+    hash = "sha256-Nq7H/qm58j77YmYmlkEhU8Hfh59Z2+Vj+4apn31HHHc=";
   };
 
   cmakeFlags = [
@@ -108,13 +108,15 @@ stdenv.mkDerivation (finalAttrs: {
         "dwarfs/tools_test.end_to_end/*"
         "dwarfs/tools_test.mutating_and_error_ops/*"
         "dwarfs/tools_test.categorize/*"
+
         # Requires a working FUSE device and fusermount3, unavailable in sandbox.
-        "tools_test.timestamps_fuse*"
-        "tools_test.dwarfs_automount*"
-        "tools_test.dwarfs_fsname_and_subtype*"
+        "dwarfs/fuse_driver_test*"
+        "tools_test.dwarfs_obsolete_options*"
+
         "sparse_files_test.random_large_files*"
         "sparse_files_test.random_small_files_fuse*"
         "sparse_files_test.huge_holes_fuse*"
+
         # Requires xattr support unavailable in sandbox.
         "xattr_test.portable_xattr"
       ];
