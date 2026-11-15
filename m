From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] cinnamon-gsettings-overrides: Add velocitty
Date: Sun, 15 Nov 2026 05:49:25 +0000
Message-ID: <588480.patch.4678cb1ece4d@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/4678cb1ece4dc5081d430fd5d119e3c75d7520be
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mint-artwork overrides velocitty palette.
---
 .../ci/cinnamon-gsettings-overrides/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
index e13359fbbd93..b3c4c0aacab3 100644
--- a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
+++ b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
@@ -2,7 +2,6 @@
   lib,
   runCommand,
   glib,
-  gnome-terminal,
   gtk3,
   gsettings-desktop-schemas,
   extraGSettingsOverrides ? "",
@@ -16,6 +15,7 @@
   cinnamon-session,
   cinnamon-settings-daemon,
   cinnamon,
+  velocitty,
 }:
 
 let
@@ -34,22 +34,11 @@ let
     cinnamon-session
     cinnamon-settings-daemon
     cinnamon
-    gnome-terminal
     gsettings-desktop-schemas
     gtk3
+    velocitty
   ]
   ++ extraGSettingsOverridePackages;
-
-  gsettingsOverrides = ''
-    # Use Fedora's default to make text readable and
-    # restore ununified menu.
-    # https://github.com/NixOS/nixpkgs/issues/200017
-    [org.gnome.Terminal.Legacy.Settings]
-    theme-variant='dark'
-    unified-menu=false
-
-    ${extraGSettingsOverrides}
-  '';
 in
 
 # TODO: Having https://github.com/NixOS/nixpkgs/issues/54150 would supersede this
@@ -67,7 +56,7 @@ runCommand "cinnamon-gsettings-overrides" { preferLocalBuild = true; } ''
   chmod -R a+w "$data_dir"
 
   cat - > "$schema_dir/nixos-defaults.gschema.override" <<- EOF
-  ${gsettingsOverrides}
+  ${extraGSettingsOverrides}
   EOF
 
   ${glib.dev}/bin/glib-compile-schemas --strict "$schema_dir"
