From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager: add appindicator support
Date: Sat, 14 Mar 2026 03:03:52 +0000
Message-ID: <499738.patch.91fcb24c70f9@nixpkgs.nixlore.dev>
In-Reply-To: <499738@nixpkgs.nixlore.dev>
References: <499738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499738/commits/91fcb24c70f902d7ddb9ed735ad2346e20bb4308
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virt-manager/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vi/virt-manager/package.nix b/pkgs/by-name/vi/virt-manager/package.nix
index 293e66c7ce0c..558ee52eba3c 100644
--- a/pkgs/by-name/vi/virt-manager/package.nix
+++ b/pkgs/by-name/vi/virt-manager/package.nix
@@ -18,6 +18,7 @@
   libosinfo,
   adwaita-icon-theme,
   gtksourceview4,
+  libayatana-appindicator,
   xorriso,
   spiceSupport ? true,
   spice-gtk ? null,
@@ -70,6 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
     libosinfo
     gtksourceview4
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libayatana-appindicator
+  ]
   ++ lib.optionals spiceSupport [
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
