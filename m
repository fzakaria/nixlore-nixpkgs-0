From: "Ryan Lahfa" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/nix: move nix.nixPath into nix.settings.nix-path"
Date: Mon, 05 Oct 2026 11:41:29 +0000
Message-ID: <570480.patch.eae02ba40e19@nixpkgs.nixlore.dev>
In-Reply-To: <570480@nixpkgs.nixlore.dev>
References: <570480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570480/commits/eae02ba40e1945ff1e391c2d881ab4a3fab28e6c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-channel.nix        |  9 +++------
 nixos/modules/misc/nixpkgs-flake.nix        |  2 +-
 nixos/tests/nix-required-mounts/default.nix | 10 ++++------
 3 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 583052aebdb7..4d6e19975508 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -42,7 +42,7 @@ in
         };
       };
 
-      settings.nix-path = mkOption {
+      nixPath = mkOption {
         type = types.listOf types.str;
         default =
           if cfg.channel.enable then
@@ -80,11 +80,8 @@ in
     };
   };
 
-  imports = [
-    (lib.mkRenamedOptionModule [ "nix" "nixPath" ] [ "nix" "settings" "nix-path" ])
-  ];
-
   config = mkIf cfg.enable {
+
     environment.extraInit = mkIf cfg.channel.enable ''
       if [ -e "$HOME/.nix-defexpr/channels" ]; then
         export NIX_PATH="$HOME/.nix-defexpr/channels''${NIX_PATH:+:$NIX_PATH}"
@@ -98,7 +95,7 @@ in
     # NIX_PATH has a non-empty default according to Nix docs, so we don't unset
     # it when empty.
     environment.sessionVariables = {
-      NIX_PATH = cfg.settings.nix-path;
+      NIX_PATH = cfg.nixPath;
     };
 
     systemd.tmpfiles.rules = lib.mkIf cfg.channel.enable [
diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix
index d192c3e1735d..10549999fd7b 100644
--- a/nixos/modules/misc/nixpkgs-flake.nix
+++ b/nixos/modules/misc/nixpkgs-flake.nix
@@ -102,7 +102,7 @@ in
         # because we would need some kind of evil shim taking the *calling* flake's self path,
         # perhaps, to ever make that work (in order to know where the Nix expr for the system came
         # from and how to call it).
-        nix.settings.nix-path = lib.mkDefault (
+        nix.nixPath = lib.mkDefault (
           [ "nixpkgs=flake:nixpkgs" ]
           ++ lib.optional config.nix.channel.enable "/nix/var/nix/profiles/per-user/root/channels"
         );
diff --git a/nixos/tests/nix-required-mounts/default.nix b/nixos/tests/nix-required-mounts/default.nix
index 18f04a5f7d28..267d077583b3 100644
--- a/nixos/tests/nix-required-mounts/default.nix
+++ b/nixos/tests/nix-required-mounts/default.nix
@@ -12,12 +12,10 @@ in
     {
       virtualisation.writableStore = true;
       system.extraDependencies = [ (pkgs.runCommand "deps" { } "mkdir $out").inputDerivation ];
-      nix.settings = {
-        experimental-features = [ "nix-command" ];
-        nix-path = [ "nixpkgs=${../../..}" ];
-        substituters = lib.mkForce [ ];
-        system-features = [ "supported-feature" ];
-      };
+      nix.nixPath = [ "nixpkgs=${../../..}" ];
+      nix.settings.substituters = lib.mkForce [ ];
+      nix.settings.system-features = [ "supported-feature" ];
+      nix.settings.experimental-features = [ "nix-command" ];
       nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
       programs.nix-required-mounts.enable = true;
       programs.nix-required-mounts.allowedPatterns.supported-feature = {
