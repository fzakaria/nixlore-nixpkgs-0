From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidwar: build with guile 3
Date: Sun, 30 Aug 2026 00:20:38 +0000
Message-ID: <557855.patch.8adaeed1e840@nixpkgs.nixlore.dev>
In-Reply-To: <557855@nixpkgs.nixlore.dev>
References: <557855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557855/commits/8adaeed1e84023925d13eafb1c24f456b88a240b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquidwar/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liquidwar/package.nix b/pkgs/by-name/li/liquidwar/package.nix
index b629af3c5180..8da0022a3421 100644
--- a/pkgs/by-name/li/liquidwar/package.nix
+++ b/pkgs/by-name/li/liquidwar/package.nix
@@ -11,7 +11,7 @@
   expat,
   gettext,
   perl,
-  guile_2_0,
+  guile,
   SDL,
   SDL_image,
   SDL_mixer,
@@ -39,11 +39,30 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1976nnl83d8wspjhb5d5ivdvdxgb8lp34wp54jal60z4zad581fn";
   };
 
+  postPatch =
+    # configure: Liquid War 6 needs Guile 1.8 or 2.0
+    ''
+      substituteInPlace configure \
+        --replace-fail "guile/2.0" "guile/3.0" \
+        --replace-fail "guile-2.0" "guile-3.0" \
+        --replace-fail "LIBGUILE2" "LIBGUILE3"
+    ''
+    # error: 'SCM_LIST0' undeclared (first use in this function)
+    + ''
+      substituteInPlace src/lib/lw6-funcs{ldr,gui,pil,sys}.c \
+        --replace-fail "SCM_LIST0" "SCM_EOL"
+    ''
+    # ATTENTION! script returned false, something is wrong
+    + ''
+      substituteInPlace script/liquidwar6.scm \
+        --replace-fail "(lazy-catch #t" "(catch #t"
+    '';
+
   buildInputs = [
     xorgproto
     libx11
     gmp
-    guile_2_0
+    guile
     libjpeg
     libpng
     expat
