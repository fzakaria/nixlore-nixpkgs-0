From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sbclPackages.named-readtables: fix build with SBCL 2.6.0
Date: Mon, 16 Feb 2026 14:54:35 +0000
Message-ID: <491068.patch.76d77908d6f5@nixpkgs.nixlore.dev>
In-Reply-To: <491068@nixpkgs.nixlore.dev>
References: <491068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491068/commits/76d77908d6f599d9e65d2a3e7b5cdf29376a361b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SBCL commit 00eabf5 changed the readtable's base-char-macro-array to
store 0 instead of NIL for non-macro characters. Since (if 0 ...) is
truthy in Common Lisp, the named-readtables readtable iterator
incorrectly yields all characters, causing assertion failures in
check-reader-macro-conflict when packages like cl-interpol,
pythonic-string-reader, and antik-base merge readtables.

Apply upstream fix from melisgl/named-readtables@6eea566.
---
 pkgs/development/lisp-modules/ql.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 725a6353f983..ffa7c0d08aa4 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -12,6 +12,15 @@ let
 
   overrides = (
     self: super: {
+      named-readtables = super.named-readtables.overrideLispAttrs (o: {
+        patches = (o.patches or [ ]) ++ [
+          (pkgs.fetchpatch {
+            name = "named-readtables-sbcl-fix.patch";
+            url = "https://github.com/melisgl/named-readtables/commit/6eea56674442b884a4fee6ede4c8aad63541aa5b.patch";
+            hash = "sha256-ZkmBz50tkJutCNhrgVTHyE+sxRjmL8y7YC7yewrmves=";
+          })
+        ];
+      });
       cl_plus_ssl = super.cl_plus_ssl.overrideLispAttrs (o: {
         nativeLibs = [ pkgs.openssl ];
       });
