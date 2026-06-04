From: "Edward Wawrzynski" <edward.wawrzynski@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add wrapGAppsHook3
Date: Thu, 04 Jun 2026 11:38:40 +0000
Message-ID: <527930.patch.42d6d7792b73@nixpkgs.nixlore.dev>
In-Reply-To: <527930@nixpkgs.nixlore.dev>
References: <527930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527930/commits/42d6d7792b7303b762697d04a61f04601cc5610d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes file pickers on GNOME/GTK environments.

Co-authored-by: Seth Flynn <getchoo@tuta.io>
Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 93eb82879196d61e775c817a403e95b0d733930b)
---
 pkgs/by-name/pr/prismlauncher/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 16790a473abb..785832d4e178 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -27,6 +27,7 @@
   symlinkJoin,
   udev,
   vulkan-loader,
+  wrapGAppsHook3,
   xrandr,
 
   additionalLibs ? [ ],
@@ -61,7 +62,10 @@ symlinkJoin {
 
   paths = [ prismlauncher' ];
 
-  nativeBuildInputs = [ kdePackages.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    kdePackages.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
 
   buildInputs = [
     kdePackages.qtbase
@@ -71,6 +75,10 @@ symlinkJoin {
   ++ lib.optional stdenv.hostPlatform.isLinux kdePackages.qtwayland;
 
   postBuild = ''
+    # Required for org.gtk.Settings.FileChooser
+    gappsWrapperArgsHook
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+
     wrapQtAppsHook
   '';
 
