From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] freeipmi: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:52 +0000
Message-ID: <598343.patch.fdbd07f9e6b1@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/fdbd07f9e6b1f489208c3d8894ad82be66a44515
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeipmi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/freeipmi/package.nix b/pkgs/by-name/fr/freeipmi/package.nix
index 0209ec777673..92452b474634 100644
--- a/pkgs/by-name/fr/freeipmi/package.nix
+++ b/pkgs/by-name/fr/freeipmi/package.nix
@@ -4,6 +4,7 @@
   lib,
   stdenv,
   argp-standalone,
+  bashNonInteractive,
   libgcrypt,
   readline,
   libgpg-error,
@@ -21,7 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of the wrapper and init scripts
     libgcrypt
     readline
     libgpg-error
