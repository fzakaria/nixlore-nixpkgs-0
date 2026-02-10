From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixfmt-tree: set version in name
Date: Tue, 10 Feb 2026 13:20:23 +0000
Message-ID: <489084.patch.6d430ee422b2@nixpkgs.nixlore.dev>
In-Reply-To: <489084@nixpkgs.nixlore.dev>
References: <489084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489084/commits/6d430ee422b28e7566778d40891594752eae5c4e
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plumbs through the underlying formatters version into the wrapper
---
 pkgs/by-name/ni/nixfmt-tree/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
index d66d23ef3d2e..1f397b8757fb 100644
--- a/pkgs/by-name/ni/nixfmt-tree/package.nix
+++ b/pkgs/by-name/ni/nixfmt-tree/package.nix
@@ -21,7 +21,7 @@ let
   isNixfmt = p: p.meta.mainProgram or null == "nixfmt";
 
   treefmtWithConfig = treefmt.withConfig {
-    name = "nixfmt-tree";
+    name = "nixfmt-tree-${nixfmtPackage.version}";
 
     settings = lib.mkMerge [
       # Default settings
