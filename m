From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbclPackages.named-readtables: fix build
Date: Sun, 22 Feb 2026 03:50:27 +0000
Message-ID: <492932.patch.547f9df74d27@nixpkgs.nixlore.dev>
In-Reply-To: <492932@nixpkgs.nixlore.dev>
References: <492932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492932/commits/547f9df74d2712db26ce3e038ec7399abb89a677
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit is now included in the downloaded source, so the patch doesn't apply.
---
 pkgs/development/lisp-modules/ql.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 39d41370ed11..68812dfa6429 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -12,15 +12,6 @@ let
 
   overrides = (
     self: super: {
-      named-readtables = super.named-readtables.overrideLispAttrs (o: {
-        patches = (o.patches or [ ]) ++ [
-          (pkgs.fetchpatch {
-            name = "named-readtables-sbcl-fix.patch";
-            url = "https://github.com/melisgl/named-readtables/commit/6eea56674442b884a4fee6ede4c8aad63541aa5b.patch";
-            hash = "sha256-ZkmBz50tkJutCNhrgVTHyE+sxRjmL8y7YC7yewrmves=";
-          })
-        ];
-      });
       cl_plus_ssl = super.cl_plus_ssl.overrideLispAttrs (o: {
         nativeLibs = [ pkgs.openssl ];
       });
