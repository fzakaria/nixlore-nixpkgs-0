From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] nixos/environment: optionalAttrs for programs.less setter and PAGER=less
Date: Tue, 07 Apr 2026 19:24:25 +0000
Message-ID: <507695.patch.34e5c76a77f4@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/34e5c76a77f4d8163b5d8424d2bcf14b92466ff2
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

environment.nix defaulted PAGER to less and enabled programs.less
to ensure less was installed. Both depended on programs/less.nix,
which isn't loaded by minimal profiles.

Move the PAGER default and the programs.less.enable setter into an
optionalAttrs block keyed on (options ? programs.less), so:

- Full NixOS still sets PAGER=less and enables less.nix (same
  behavior as before).
- Minimal profiles without less.nix get no PAGER default and no
  programs.less reference.

This couples the PAGER default to less.nix's presence, which is a
more honest reflection of what the code meant to do.
---
 nixos/modules/programs/environment.nix | 99 ++++++++++++++------------
 1 file changed, 54 insertions(+), 45 deletions(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index 698c61764f4f..a52620a73ec7 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -2,7 +2,12 @@
 
 # Most of the stuff here should probably be moved elsewhere sometime.
 
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  options,
+  ...
+}:
 
 let
 
@@ -12,57 +17,61 @@ in
 
 {
 
-  config = {
-
-    environment.variables = {
-      NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
-      # note: many programs exec() this directly, so default options for less must not
-      # be specified here; do so in the default value of programs.less.envVariables instead
-      PAGER = lib.mkDefault "less";
-      EDITOR = lib.mkDefault "nano";
-    };
-
-    # since we set PAGER to this above, make sure it's installed
-    programs.less.enable = true;
-
-    environment.profiles = lib.mkAfter [
-      "/nix/var/nix/profiles/default"
-      "/run/current-system/sw"
-    ];
+  config = lib.mkMerge [
+    {
 
-    environment.sessionVariables = {
-      XDG_CONFIG_DIRS = [ "/etc/xdg" ]; # needs to be before profile-relative paths to allow changes through environment.etc
-    };
+      environment.variables = {
+        NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
+        EDITOR = lib.mkDefault "nano";
+      };
 
-    # TODO: move most of these elsewhere
-    environment.profileRelativeSessionVariables = {
-      PATH = [ "/bin" ];
-      INFOPATH = [
-        "/info"
-        "/share/info"
+      environment.profiles = lib.mkAfter [
+        "/nix/var/nix/profiles/default"
+        "/run/current-system/sw"
       ];
-      QTWEBKIT_PLUGIN_PATH = [ "/lib/mozilla/plugins/" ];
-      GTK_PATH = [
+
+      environment.sessionVariables = {
+        XDG_CONFIG_DIRS = [ "/etc/xdg" ]; # needs to be before profile-relative paths to allow changes through environment.etc
+      };
+
+      # TODO: move most of these elsewhere
+      environment.profileRelativeSessionVariables = {
+        PATH = [ "/bin" ];
+        INFOPATH = [
+          "/info"
+          "/share/info"
+        ];
+        QTWEBKIT_PLUGIN_PATH = [ "/lib/mozilla/plugins/" ];
+        GTK_PATH = [
+          "/lib/gtk-2.0"
+          "/lib/gtk-3.0"
+          "/lib/gtk-4.0"
+        ];
+        XDG_CONFIG_DIRS = [ "/etc/xdg" ];
+        XDG_DATA_DIRS = [ "/share" ];
+        LIBEXEC_PATH = [ "/libexec" ];
+      };
+
+      environment.pathsToLink = [
         "/lib/gtk-2.0"
         "/lib/gtk-3.0"
         "/lib/gtk-4.0"
       ];
-      XDG_CONFIG_DIRS = [ "/etc/xdg" ];
-      XDG_DATA_DIRS = [ "/share" ];
-      LIBEXEC_PATH = [ "/libexec" ];
-    };
-
-    environment.pathsToLink = [
-      "/lib/gtk-2.0"
-      "/lib/gtk-3.0"
-      "/lib/gtk-4.0"
-    ];
-
-    environment.extraInit = ''
-      export NIX_USER_PROFILE_DIR="/nix/var/nix/profiles/per-user/$USER"
-      export NIX_PROFILES="${builtins.concatStringsSep " " (lib.reverseList cfg.profiles)}"
-    '';
 
-  };
+      environment.extraInit = ''
+        export NIX_USER_PROFILE_DIR="/nix/var/nix/profiles/per-user/$USER"
+        export NIX_PROFILES="${builtins.concatStringsSep " " (lib.reverseList cfg.profiles)}"
+      '';
+
+    }
+    (lib.optionalAttrs (options ? programs.less) {
+      # note: many programs exec() this directly, so default options for
+      # less must not be specified here; do so in the default value of
+      # programs.less.envVariables instead.
+      environment.variables.PAGER = lib.mkDefault "less";
+      # Make sure less is installed since we default PAGER to it.
+      programs.less.enable = true;
+    })
+  ];
 
 }
