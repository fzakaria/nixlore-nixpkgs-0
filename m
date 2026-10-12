From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/48] btrfs-progs: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:16 +0000
Message-ID: <573073.patch.e4aadfe5c078@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/e4aadfe5c0782a60eab961e9839476ddbeda34bf
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btrfs-progs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/btrfs-progs/package.nix b/pkgs/by-name/bt/btrfs-progs/package.nix
index 52d1d0bb827c..b92d9d2019e8 100644
--- a/pkgs/by-name/bt/btrfs-progs/package.nix
+++ b/pkgs/by-name/bt/btrfs-progs/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  buildPackages,
+  python3,
   pkg-config,
   zstd,
   acl,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     udevCheckHook
   ]
   ++ [
-    (buildPackages.python3.withPackages (
+    (python3.withPackages (
       ps: with ps; [
         sphinx
         sphinx-rtd-theme
