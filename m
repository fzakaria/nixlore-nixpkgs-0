From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pango: fix incompatible pointer type error with Clang 22
Date: Wed, 25 Nov 2026 15:33:05 +0000
Message-ID: <593134.patch.d9db20ede4da@nixpkgs.nixlore.dev>
In-Reply-To: <593134@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134/commits/d9db20ede4da365590d8a2926b4a6f172e8df4a8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...atible-pointer-type-error-with-clang.patch | 27 +++++++++++++++++++
 pkgs/by-name/pa/pango/package.nix             |  5 ++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pa/pango/coretext-fix-incompatible-pointer-type-error-with-clang.patch

diff --git a/pkgs/by-name/pa/pango/coretext-fix-incompatible-pointer-type-error-with-clang.patch b/pkgs/by-name/pa/pango/coretext-fix-incompatible-pointer-type-error-with-clang.patch
new file mode 100644
index 000000000000..ebd751368937
--- /dev/null
+++ b/pkgs/by-name/pa/pango/coretext-fix-incompatible-pointer-type-error-with-clang.patch
@@ -0,0 +1,27 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Wed, 25 Nov 2026 08:57:18 -0500
+Subject: [PATCH] coretext: fix incompatible pointer type error with clang
+
+Clang 22 makes `-Wincompatible-pointer-types` an error by default. Add
+an explicit cast to silence the error.
+---
+ pango/pangocoretext.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pango/pangocoretext.c b/pango/pangocoretext.c
+index d42790c8..1957f448 100644
+--- a/pango/pangocoretext.c
++++ b/pango/pangocoretext.c
+@@ -283,7 +283,7 @@ _pango_core_text_font_set_font_map (PangoCoreTextFont    *font,
+ 
+   g_return_if_fail (priv->fontmap == NULL);
+ 
+-  priv->fontmap = fontmap;
++  priv->fontmap = PANGO_FONT_MAP (fontmap);
+   if (fontmap)
+     g_object_add_weak_pointer (G_OBJECT (fontmap), (gpointer *) &priv->fontmap);
+ }
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index 95ea16d3e6ec..37ed244348d4 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NCOFtso7fHNFXXyAoTt9vkSJ4AvDvUxb1u1NzkIeN0o=";
   };
 
+  patches = [
+    # Fix incompatible pointer type error with Clang 22 when building CoreText support.
+    # Upstream MR: https://gitlab.gnome.org/GNOME/pango/-/merge_requests/947
+    ./coretext-fix-incompatible-pointer-type-error-with-clang.patch
+  ];
   depsBuildBuild = [
     pkg-config
   ];
