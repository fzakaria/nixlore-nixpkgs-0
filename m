From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] epiphany: 50.4 -> 50.6
Date: Mon, 28 Sep 2026 13:37:23 +0000
Message-ID: <567877.patch.e595c3aba214@nixpkgs.nixlore.dev>
In-Reply-To: <567877@nixpkgs.nixlore.dev>
References: <567877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567877/commits/e595c3aba214414a0116193d2c959f9af289ea65
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/epiphany/-/compare/50.4...50.6

Not-cherry-picked-because: GNOME 50.5 will only reach stable
---
 pkgs/by-name/ep/epiphany/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 04542f042fd5..53fa22c276ac 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -5,7 +5,6 @@
   meson,
   ninja,
   gettext,
-  fetchpatch,
   fetchurl,
   pkg-config,
   gtk4,
@@ -40,20 +39,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "epiphany";
-  version = "50.4";
+  version = "50.6";
 
   src = fetchurl {
     url = "mirror://gnome/sources/epiphany/${lib.versions.major finalAttrs.version}/epiphany-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Hib5kB8PCL/pQ6pwFjyVMzTH7D1K78jTVOipwUCzNKc=";
+    hash = "sha256-RYIiqGlM/JFOei1t6YeQZwAajWXgCpB9lhEgWcZ61EY=";
   };
 
   patches = [
-    # Required for `CVE-2026-18487.patch` to apply
-    (fetchpatch {
-      name = "fix-ipv6-address-prettification.patch";
-      url = "https://gitlab.gnome.org/GNOME/epiphany/-/commit/e63bfdc7f117c9b60ea54b5760363ab256b9ff2b.patch";
-      hash = "sha256-9m8R5GUOBCm3xDXVHBDrV/HbjfIDL+D3wUGkkqc4RmA==";
-    })
     # Upstream issue: https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
     # Upstream PR: https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2123
     ./CVE-2026-18487.patch
