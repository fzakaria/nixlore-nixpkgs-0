From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager: add appindicator support
Date: Thu, 02 Apr 2026 11:40:33 +0000
Message-ID: <505990.patch.f0b027f8aac7@nixpkgs.nixlore.dev>
In-Reply-To: <505990@nixpkgs.nixlore.dev>
References: <505990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505990/commits/f0b027f8aac704edbb4eb6929cd5a42a47424988
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91fcb24c70f902d7ddb9ed735ad2346e20bb4308)
---
 pkgs/by-name/vi/virt-manager/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vi/virt-manager/package.nix b/pkgs/by-name/vi/virt-manager/package.nix
index b5159f0ab04f..a1742cbb7168 100644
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
@@ -70,6 +71,9 @@ stdenv.mkDerivation rec {
     libosinfo
     gtksourceview4
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libayatana-appindicator
+  ]
   ++ lib.optionals spiceSupport [
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
