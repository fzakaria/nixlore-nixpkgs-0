From: "Hugo Sales" <hugo@hsal.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: 4.22.4 -> 4.22.5
Date: Wed, 09 Sep 2026 18:42:12 +0000
Message-ID: <561695.patch.248bc8b4ceb4@nixpkgs.nixlore.dev>
In-Reply-To: <561695@nixpkgs.nixlore.dev>
References: <561695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561695/commits/248bc8b4ceb469765a76c585589758a0b5b2dd82
X-GitHub-Login: someonewithpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtk/-/blob/4.22.5/NEWS

Drops three backported patches, now in the release: the 32-bit VkImage
build fix (!9989), the Wayland session cleanup null check (added to
staging by #544742 while this PR was open), and the munmap() fix for
the dmabuf format table (!10305).

The munmap() one is the reason for this PR. linux_dmabuf_format_table()
unmapped info->dmabuf_formats (a heap struct) instead of
info->dmabuf_format_table. Usually a silent EINVAL, but when malloc()
returns a page-aligned chunk it unmaps live heap and the next
g_clear_pointer() in linux_dmabuf_done() segfaults. Any GTK4 Wayland
client hits it when the compositor re-sends
zwp_linux_dmabuf_feedback_v1.format_table, which Hyprland does on every
monitor hotplug or DisplayPort link retrain.

Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/gt/gtk4/package.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
index e3ad4dbb9358..5e7c60fb52ff 100644
--- a/pkgs/by-name/gt/gtk4/package.nix
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -4,7 +4,6 @@
   buildPackages,
   replaceVars,
   fetchurl,
-  fetchpatch,
   pkg-config,
   docutils,
   gettext,
@@ -76,7 +75,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk4";
-  version = "4.22.4";
+  version = "4.22.5";
 
   outputs = [
     "out"
@@ -92,22 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor finalAttrs.version}/gtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Ub2fYMfSOmZaVWxzZMIfsuTiglZrPn4JJFXo+RAzCJM=";
+    hash = "sha256-L928kwhbAuqzORBdnQxBCIp1t8isN/zXYn6qwQyfeKU=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-32bit-VkImage-null.patch";
-      url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/10d43de8f4f942cb591ada3103474bd7213425f1.patch";
-      hash = "sha256-DJIL6M3XcsjBoMO77OxNi84d1DxAphAfot3N7Nq1QqQ=";
-    })
-    (fetchpatch {
-      name = "gtkapplication-wayland-null-check.patch";
-      url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/221cd8e1904f2ca35d89dff3c1068616c6ce588c.patch";
-      hash = "sha256-SLMmWDZ2mLXW3/GJfFdoszthNg4Hd15yvZO2XOld4Uw=";
-    })
-  ];
-
   depsBuildBuild = [
     pkg-config
   ];
