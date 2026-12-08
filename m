From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gajim: 2.7.0 -> 2.8.0
Date: Tue, 08 Dec 2026 08:32:30 +0000
Message-ID: <599120.patch.ae8a56509081@nixpkgs.nixlore.dev>
In-Reply-To: <599120@nixpkgs.nixlore.dev>
References: <599120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599120/commits/ae8a5650908185ed636422bb37c8bf77eba94d7f
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/gajim/gajim/-/blob/2.8.0/ChangeLog

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/ga/gajim/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gajim/package.nix b/pkgs/by-name/ga/gajim/package.nix
index 29ba04d1806a..d4105c63bb2e 100644
--- a/pkgs/by-name/ga/gajim/package.nix
+++ b/pkgs/by-name/ga/gajim/package.nix
@@ -12,6 +12,8 @@
   gtksourceview5,
   glib-networking,
   libadwaita,
+  libglycin-gtk4,
+  glycin-loaders,
 
   # Optional dependencies
   enableJingle ? true,
@@ -42,13 +44,13 @@ let
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gajim";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitLab {
     owner = "gajim";
     repo = "gajim";
     tag = finalAttrs.version;
-    hash = "sha256-85ilpq/PMdrXjNdWUTxrdrfcRPdsh8ir5iNbRVgE0xM=";
+    hash = "sha256-ktH7poY89vpXaZiKPqzcSwWweu/YHroc51ZvaB1CBOI=";
   };
 
   pyproject = true;
@@ -58,6 +60,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     adwaita-icon-theme
     gtksourceview5
     glib-networking
+    libglycin-gtk4
+    glycin-loaders # includes HEIF support
     gstreamer
     gst-plugins-base
   ]
@@ -98,7 +102,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     with python3.pkgs;
     [
       css-parser
-      emoji
       httpx2
       keyring
       nbxmpp
@@ -120,6 +123,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     python3.pkgs.pytestCheckHook
   ];
 
+  preCheck = ''
+    export XDG_DATA_DIRS=${glycin-loaders}/share:$XDG_DATA_DIRS
+  '';
+
   # necessary for wrapGAppsHook3
   strictDeps = false;
 
