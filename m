From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/nix: Move systemPackages, tmpfiles, and build users to settings module
Date: Mon, 29 Jun 2026 16:32:40 +0000
Message-ID: <536721.patch.058289cc6a49@nixpkgs.nixlore.dev>
In-Reply-To: <536721@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721/commits/058289cc6a49015ed9fd14e12c32f51bad243023
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix.nix                 | 57 +++++++++++++++++++
 nixos/modules/programs/lix.nix               | 34 ------------
 nixos/modules/services/system/nix-daemon.nix | 58 --------------------
 3 files changed, 57 insertions(+), 92 deletions(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index bc30e9c5a202..671d0f7865e1 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -91,6 +91,25 @@ let
       "nix.conf"
       cfg.settings;
 
+  makeNixBuildUser = nr: {
+    name = "nixbld${toString nr}";
+    value = {
+      description = "Nix build user ${toString nr}";
+
+      /*
+        For consistency with the setgid(2), setuid(2), and setgroups(2)
+        calls in `libstore/build.cc', don't add any supplementary group
+        here except "nixbld".
+      */
+      uid = builtins.add config.ids.uids.nixbld nr;
+      isSystemUser = true;
+      group = "nixbld";
+      extraGroups = [ "nixbld" ];
+    };
+  };
+
+  nixbldUsers = lib.listToAttrs (map makeNixBuildUser (lib.range 1 cfg.nrBuildUsers));
+
 in
 {
   imports = [
@@ -179,6 +198,16 @@ in
         description = "Additional text appended to {file}`nix.conf`.";
       };
 
+      nrBuildUsers = lib.mkOption {
+        type = lib.types.int;
+        description = ''
+          Number of `nixbld` user accounts created to
+          perform secure concurrent builds.  If you receive an error
+          message saying that “all build users are currently in use”,
+          you should increase this value.
+        '';
+      };
+
       settings = mkOption {
         type = types.submodule {
           freeformType = semanticConfType;
@@ -384,6 +413,20 @@ in
   };
 
   config = mkIf cfg.enable {
+    environment.systemPackages = [
+      nixPackage
+      pkgs.nix-info
+    ]
+    ++ lib.optional config.programs.bash.completion.enable pkgs.nix-bash-completions;
+
+    systemd.tmpfiles.rules = [
+      "d  /nix/var                           0755 root root - -"
+      "L+ /nix/var/nix/gcroots/booted-system 0755 root root - /run/booted-system"
+      # Boot-time cleanup
+      "R! /nix/var/nix/gcroots/tmp           -    -    -    - -"
+      "R! /nix/var/nix/temproots             -    -    -    - -"
+    ];
+
     environment.etc."nix/nix.conf".source = nixConf;
     nix.settings = {
       trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
@@ -391,5 +434,19 @@ in
       substituters = mkAfter [ "https://cache.nixos.org/" ];
       system-features = defaultSystemFeatures;
     };
+
+    nix.nrBuildUsers = lib.mkDefault (
+      if cfg.settings.auto-allocate-uids or false then
+        0
+      else
+        lib.max 32 (if cfg.settings.max-jobs == "auto" then 0 else cfg.settings.max-jobs)
+    );
+
+    users.users = nixbldUsers;
+
+    services.displayManager.hiddenUsers = lib.attrNames nixbldUsers;
+
+    # Legacy configuration conversion.
+    nix.settings.sandbox-fallback = false;
   };
 }
diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
index 44402ac00ca3..d08a70a00510 100644
--- a/nixos/modules/programs/lix.nix
+++ b/nixos/modules/programs/lix.nix
@@ -1,7 +1,6 @@
 {
   config,
   lib,
-  pkgs,
   ...
 }:
 let
@@ -30,19 +29,6 @@ let
     };
   };
 
-  makeNixBuildUser = nr: {
-    name = "nixbld${toString nr}";
-    value = {
-      description = "Lix build user ${toString nr}";
-      uid = builtins.add config.ids.uids.nixbld nr;
-      isSystemUser = true;
-      group = "nixbld";
-      extraGroups = [ "nixbld" ];
-    };
-  };
-
-  nixbldUsers = lib.listToAttrs (map makeNixBuildUser (lib.range 1 cfg.nrBuildUsers));
-
 in
 
 {
@@ -50,12 +36,6 @@ in
     # Require the tun kernel module for pasta, can be disabled if pasta is not used.
     boot.kernelModules.tun = lib.mkDefault true;
 
-    environment.systemPackages = [
-      nixPackage
-      pkgs.nix-info
-    ]
-    ++ lib.optional (config.programs.bash.completion.enable) pkgs.nix-bash-completions;
-
     systemd.packages = [ nixPackage ];
 
     systemd.tmpfiles.packages = [ nixPackage ];
@@ -113,19 +93,5 @@ in
 
     # Set up the environment variables for running Nix.
     environment.sessionVariables = cfg.envVars;
-
-    nix.nrBuildUsers = lib.mkDefault (
-      if cfg.settings.auto-allocate-uids or false then
-        0
-      else
-        lib.max 32 (if cfg.settings.max-jobs == "auto" then 0 else cfg.settings.max-jobs)
-    );
-
-    users.users = nixbldUsers;
-
-    services.displayManager.hiddenUsers = lib.attrNames nixbldUsers;
-
-    # Legacy configuration conversion.
-    nix.settings.sandbox-fallback = false;
   };
 }
diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index cb6c8c556468..182e9d5c26c1 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -7,7 +7,6 @@
 {
   config,
   lib,
-  pkgs,
   ...
 }:
 let
@@ -16,25 +15,6 @@ let
 
   nixPackage = cfg.package.out;
 
-  makeNixBuildUser = nr: {
-    name = "nixbld${toString nr}";
-    value = {
-      description = "Nix build user ${toString nr}";
-
-      /*
-        For consistency with the setgid(2), setuid(2), and setgroups(2)
-        calls in `libstore/build.cc', don't add any supplementary group
-        here except "nixbld".
-      */
-      uid = builtins.add config.ids.uids.nixbld nr;
-      isSystemUser = true;
-      group = "nixbld";
-      extraGroups = [ "nixbld" ];
-    };
-  };
-
-  nixbldUsers = lib.listToAttrs (map makeNixBuildUser (lib.range 1 cfg.nrBuildUsers));
-
 in
 
 {
@@ -264,37 +244,13 @@ in
         default = { };
         description = "Environment variables used by Nix.";
       };
-
-      nrBuildUsers = lib.mkOption {
-        type = lib.types.int;
-        description = ''
-          Number of `nixbld` user accounts created to
-          perform secure concurrent builds.  If you receive an error
-          message saying that “all build users are currently in use”,
-          you should increase this value.
-        '';
-      };
     };
   };
 
   ###### implementation
 
   config = lib.mkMerge [
-    (lib.mkIf cfg.enable {
-      systemd.tmpfiles.rules = [
-        "d  /nix/var                           0755 root root - -"
-        "L+ /nix/var/nix/gcroots/booted-system 0755 root root - /run/booted-system"
-        # Boot-time cleanup
-        "R! /nix/var/nix/gcroots/tmp           -    -    -    - -"
-        "R! /nix/var/nix/temproots             -    -    -    - -"
-      ];
-    })
     (lib.mkIf (cfg.enable && nixPackage.pname != "lix") {
-      environment.systemPackages = [
-        nixPackage
-        pkgs.nix-info
-      ]
-      ++ lib.optional (config.programs.bash.completion.enable) pkgs.nix-bash-completions;
 
       systemd.packages = [ nixPackage ];
 
@@ -363,20 +319,6 @@ in
 
       # Set up the environment variables for running Nix.
       environment.sessionVariables = cfg.envVars;
-
-      nix.nrBuildUsers = lib.mkDefault (
-        if cfg.settings.auto-allocate-uids or false then
-          0
-        else
-          lib.max 32 (if cfg.settings.max-jobs == "auto" then 0 else cfg.settings.max-jobs)
-      );
-
-      users.users = nixbldUsers;
-
-      services.displayManager.hiddenUsers = lib.attrNames nixbldUsers;
-
-      # Legacy configuration conversion.
-      nix.settings.sandbox-fallback = false;
     })
   ];
 
