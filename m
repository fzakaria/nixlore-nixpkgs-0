From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] snapshot: 50.0 -> 51.beta
Date: Thu, 03 Sep 2026 11:49:36 +0000
Message-ID: <559510.patch.8aa90b926bd4@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/8aa90b926bd45cede6a673ca708a5694eb86ceee
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/snapshot/-/compare/50.0...51.beta
---
 pkgs/by-name/sn/snapshot/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sn/snapshot/package.nix b/pkgs/by-name/sn/snapshot/package.nix
index 3453c0fca4eb..19b25e4bd61c 100644
--- a/pkgs/by-name/sn/snapshot/package.nix
+++ b/pkgs/by-name/sn/snapshot/package.nix
@@ -18,19 +18,17 @@
   gtk4,
   libadwaita,
   libcamera,
-  lcms2,
-  libseccomp,
   pipewire,
   gnome,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snapshot";
-  version = "50.0";
+  version = "51.beta";
 
   src = fetchurl {
     url = "mirror://gnome/sources/snapshot/${lib.versions.major finalAttrs.version}/snapshot-${finalAttrs.version}.tar.xz";
-    hash = "sha256-7J2vmIPrkDMJEbtR5rae7YydvdVDjoZK3JDuVaX+nu0=";
+    hash = "sha256-EJh3LdDkKlRLkQuOpXNGdeRDMvAJOr0riBzNAQI1+so=";
   };
 
   cargoVendorDir = "vendor";
@@ -60,15 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
     libcamera # for the gstreamer plugin
-    lcms2
-    libseccomp
     pipewire # for device provider
   ];
 
   postPatch = ''
     substituteInPlace src/meson.build --replace-fail \
-      "'cp', cargo_target / rust_target / meson.project_name()" \
-      "'cp', cargo_target / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / meson.project_name()"
+      "cargo_target / rust_target / meson.project_name()," \
+      "cargo_target / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / meson.project_name(),"
   '';
 
   preFixup = ''
