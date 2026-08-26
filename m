From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-unfree-redistributable: disable cuda support and filter any cuda/nvidia matches
Date: Wed, 26 Aug 2026 07:25:22 +0000
Message-ID: <556662.patch.a36a84626344@nixpkgs.nixlore.dev>
In-Reply-To: <556662@nixpkgs.nixlore.dev>
References: <556662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556662/commits/a36a84626344eb692aa95aa19930ce5df3ed68f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b76e00dfdd452073b276af5ace43593704ca8dd2)
---
 pkgs/top-level/release-unfree-redistributable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-unfree-redistributable.nix b/pkgs/top-level/release-unfree-redistributable.nix
index cf5c8a4d4987..8ec12c4c4d2e 100644
--- a/pkgs/top-level/release-unfree-redistributable.nix
+++ b/pkgs/top-level/release-unfree-redistributable.nix
@@ -34,7 +34,7 @@
     config = {
       allowAliases = false;
       allowUnfree = true;
-      cudaSupport = true;
+      cudaSupport = false;
       inHydra = true;
     };
 
@@ -93,7 +93,7 @@ let
     attrPath: !(lib.hasPrefix "linuxKernel" attrPath || lib.hasPrefix "linuxPackages" attrPath);
 
   # This is handled by release-cuda.nix
-  isNotCudaPackage = attrPath: !(lib.hasPrefix "cuda" attrPath);
+  isNotCudaPackage = attrPath: !(lib.hasInfix "cuda" attrPath || lib.hasInfix "nvidia" attrPath);
 
   canSubstituteSrc =
     pkg:
