From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/power-management: only create systemd units when used
Date: Mon, 09 Mar 2026 19:25:16 +0000
Message-ID: <498320.patch.4a4cbabd3ee0@nixpkgs.nixlore.dev>
In-Reply-To: <498320@nixpkgs.nixlore.dev>
References: <498320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498320/commits/4a4cbabd3ee0020338bc17bee48de80ce1bfc814
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a service's `script` attribute is the empty string, the systemd module
treats it as "unset". This leads to services without `ExecStart`
directives, which fail to validate.

We could simply write dummy values to ensure we create empty scripts,
but it's cleaner (IMO) to simply not create services/targets we don't need.

fixes #498310
---
 nixos/modules/config/power-management.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
index 47b3ad908f0a..a87558bdd0d4 100644
--- a/nixos/modules/config/power-management.nix
+++ b/nixos/modules/config/power-management.nix
@@ -91,6 +91,7 @@ in
     '';
 
     systemd.targets.post-resume = {
+      enable = config.systemd.services.post-resume.enable;
       description = "Post-Resume Actions";
       requires = [ "post-resume.service" ];
       after = [ "post-resume.service" ];
@@ -101,6 +102,7 @@ in
     systemd.services = {
       # Service executed before suspending/hibernating.
       pre-sleep = {
+        enable = cfg.powerDownCommands != "";
         description = "Pre-Sleep Actions";
         wantedBy = [ "sleep.target" ];
         before = [ "sleep.target" ];
@@ -110,6 +112,7 @@ in
 
       # Service executed after resuming from suspend/hibernate
       post-resume = {
+        enable = cfg.powerUpCommands != "" || cfg.resumeCommands != "";
         description = "Post-Resume Actions";
         # Pulled in by post-resume.service above
         after = [ "sleep.target" ];
@@ -123,6 +126,7 @@ in
 
       # Service executed before shutdown
       pre-shutdown = {
+        enable = cfg.powerDownCommands != "";
         description = "Pre-Shutdown Actions";
         wantedBy = [
           "shutdown.target"
@@ -137,6 +141,7 @@ in
 
       # Service executed after boot
       post-boot = {
+        enable = cfg.bootCommands != "" || cfg.powerUpCommands != "";
         description = "Post-Boot Actions";
         # It's not well defined at what point in the bootup sequence this should run
         # we should eventually just remove this.
