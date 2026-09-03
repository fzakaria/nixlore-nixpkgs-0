From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] epiphany: 50.4 -> 51.rc
Date: Thu, 03 Sep 2026 11:48:44 +0000
Message-ID: <559510.patch.4a6912422eed@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/4a6912422eed45274d2a1a16aab6755f2044b6d2
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/epiphany/-/compare/50.4...51.rc
---
 pkgs/by-name/ep/epiphany/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 04542f042fd5..2ca546248041 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -33,6 +33,7 @@
   gst_all_1,
   json-glib,
   libadwaita,
+  libpwquality,
   buildPackages,
   withPantheon ? false,
   pantheon,
@@ -40,20 +41,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "epiphany";
-  version = "50.4";
+  version = "51.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/epiphany/${lib.versions.major finalAttrs.version}/epiphany-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Hib5kB8PCL/pQ6pwFjyVMzTH7D1K78jTVOipwUCzNKc=";
+    hash = "sha256-FNWFwPpQmgifUqlWIZkswvn+xPvWDUpseUt/lOc7vQw=";
   };
 
   patches = [
-    # Required for `CVE-2026-18487.patch` to apply
-    (fetchpatch {
-      name = "fix-ipv6-address-prettification.patch";
-      url = "https://gitlab.gnome.org/GNOME/epiphany/-/commit/e63bfdc7f117c9b60ea54b5760363ab256b9ff2b.patch";
-      hash = "sha256-9m8R5GUOBCm3xDXVHBDrV/HbjfIDL+D3wUGkkqc4RmA==";
-    })
+    # Remove when updating to 51.0
     # Upstream issue: https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
     # Upstream PR: https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2123
     ./CVE-2026-18487.patch
@@ -90,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     isocodes
     json-glib
     libadwaita
+    libpwquality
     libportal-gtk4
     libarchive
     libsecret
