From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: only create systemd units when used
Date: Tue, 10 Mar 2026 09:18:34 +0000
Message-ID: <498320.rc2910393661@nixpkgs.nixlore.dev>
In-Reply-To: <498320.rc2907724615@nixpkgs.nixlore.dev>
References: <498320@nixpkgs.nixlore.dev> <498320.rc2907724615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498320#discussion_r2910393661
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -101,6 +102,7 @@ in
>      systemd.services = {
>        # Service executed before suspending/hibernating.
>        pre-sleep = {
> +        enable = cfg.powerDownCommands != "";

You can just do this.
Because `config.systemd.services.post-resume.script` is never empty.
```diff
diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
index a87558bdd0d4..d7c81d3a1af3 100644
--- a/nixos/modules/config/power-management.nix
+++ b/nixos/modules/config/power-management.nix
@@ -91,7 +91,6 @@ in
     '';
 
     systemd.targets.post-resume = {
-      enable = config.systemd.services.post-resume.enable;
       description = "Post-Resume Actions";
       requires = [ "post-resume.service" ];
       after = [ "post-resume.service" ];
@@ -101,8 +100,7 @@ in
 
     systemd.services = {
       # Service executed before suspending/hibernating.
-      pre-sleep = {
-        enable = cfg.powerDownCommands != "";
+      pre-sleep = lib.mkIf (cfg.powerDownCommands != "") {
         description = "Pre-Sleep Actions";
         wantedBy = [ "sleep.target" ];
         before = [ "sleep.target" ];
@@ -112,7 +110,6 @@ in
 
       # Service executed after resuming from suspend/hibernate
       post-resume = {
-        enable = cfg.powerUpCommands != "" || cfg.resumeCommands != "";
         description = "Post-Resume Actions";
         # Pulled in by post-resume.service above
         after = [ "sleep.target" ];
@@ -125,8 +122,7 @@ in
       };
 
       # Service executed before shutdown
-      pre-shutdown = {
-        enable = cfg.powerDownCommands != "";
+      pre-shutdown = lib.mkIf (cfg.powerDownCommands != "") {
         description = "Pre-Shutdown Actions";
         wantedBy = [
           "shutdown.target"
@@ -140,8 +136,7 @@ in
       };
 
       # Service executed after boot
-      post-boot = {
-        enable = cfg.bootCommands != "" || cfg.powerUpCommands != "";
+      post-boot = lib.mkIf (cfg.bootCommands != "" || cfg.powerUpCommands != "") {
         description = "Post-Boot Actions";
         # It's not well defined at what point in the bootup sequence this should run
         # we should eventually just remove this.
```
