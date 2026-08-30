From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g-wrap: build with guile 3
Date: Sun, 30 Aug 2026 00:37:52 +0000
Message-ID: <557860.patch.8531f22ac784@nixpkgs.nixlore.dev>
In-Reply-To: <557860@nixpkgs.nixlore.dev>
References: <557860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557860/commits/8531f22ac784a1c26f5413a0caccfaf84244ca6d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/g-/g-wrap/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/g-/g-wrap/package.nix b/pkgs/by-name/g-/g-wrap/package.nix
index 63ef4c7a8658..9e8e3863a8f7 100644
--- a/pkgs/by-name/g-/g-wrap/package.nix
+++ b/pkgs/by-name/g-/g-wrap/package.nix
@@ -2,7 +2,7 @@
   fetchurl,
   lib,
   stdenv,
-  guile_2_2,
+  guile,
   guile-lib,
   libffi,
   pkg-config,
@@ -18,12 +18,23 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0ak0bha37dfpj9kmyw1r8fj8nva639aw5xr66wr5gd3l1rqf5xhg";
   };
 
+  # https://lists.gnu.org/r/guix-patches/2022-11/msg01596.html
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail "2.2 2.0" "3.0 2.2 2.0"
+    substituteInPlace guile/g-wrap/guile-runtime.c \
+      --replace-fail "scm_class_top" 'scm_c_public_ref ("oop goops", "<top>")' \
+      --replace-fail "scm_class_method" 'scm_c_public_ref ("oop goops", "<method>")' \
+      --replace-fail "scm_class_generic" 'scm_c_public_ref ("oop goops", "<generic>")' \
+      --replace-fail "scm_memory_error(func_name)" "scm_report_out_of_memory ()"
+  '';
+
   nativeBuildInputs = [ pkg-config ];
 
   # Note: Glib support is optional, but it's quite useful (e.g., it's used by
   # Guile-GNOME).
   buildInputs = [
-    guile_2_2
+    guile
     glib
     guile-lib
   ];
