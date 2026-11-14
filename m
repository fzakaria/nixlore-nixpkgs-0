From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] fractal: fix build, enable strictDeps and __structuredAttrs
Date: Sat, 14 Nov 2026 01:43:00 +0000
Message-ID: <587931.patch.94bac14bcf76@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/94bac14bcf762df460fb540dd3b3bf73950f93f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fractal/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index c8e01af51032..053eda4000a6 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -19,6 +19,7 @@
   desktop-file-utils,
   appstream-glib,
   openssl,
+  aws-lc,
   pipewire,
   libshumate,
   wrapGAppsHook4,
@@ -35,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fractal";
   version = "14.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
@@ -88,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     libglycin-gtk4
     openssl
+    aws-lc
     pipewire
     libshumate
     sqlite
