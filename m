From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convey: 50.2-1 -> 51.0
Date: Tue, 10 Nov 2026 12:55:07 +0000
Message-ID: <586080.patch.015007565382@nixpkgs.nixlore.dev>
In-Reply-To: <586080@nixpkgs.nixlore.dev>
References: <586080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586080/commits/0150075653822919aabc7ca852c7c5e962e73f98
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/donnybeelo/convey/-/compare/50.2-1...51.0

Changelog: https://gitlab.gnome.org/donnybeelo/convey/-/blob/51.0/NEWS?ref_type=tags
---
 pkgs/by-name/co/convey/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/convey/package.nix b/pkgs/by-name/co/convey/package.nix
index 3af8f7197948..fd018e275da2 100644
--- a/pkgs/by-name/co/convey/package.nix
+++ b/pkgs/by-name/co/convey/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   pkg-config,
   gtk4,
+  ibus,
   vala,
   enchant,
   wrapGAppsHook3,
@@ -50,14 +51,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "convey";
-  version = "50.2-1";
+  version = "51.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "donnybeelo";
     repo = "convey";
     tag = finalAttrs.version;
-    hash = "sha256-YFdAhC7xPGaqEdDuv1Kb6b1NHjivfkc+TnXEGhpkdQw=";
+    hash = "sha256-5bkxYYzh1rmxGaF1hweTk3XH3Cp0HgQAvH9UlXXIXlk=";
   };
 
   strictDeps = true;
@@ -92,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-base
     gtk4
+    ibus
     icu
     isocodes
     json-glib
@@ -148,6 +150,8 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     # Add geary to path for geary-attach
     gappsWrapperArgs+=(--prefix PATH : "$out/bin")
+    # Prefer the ibus immodules built against the same GTK as this package.
+    gappsWrapperArgs+=(--prefix GTK_PATH : "${lib.getLib ibus}/lib/gtk-4.0")
   '';
 
   meta = {
