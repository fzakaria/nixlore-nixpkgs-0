From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/nebula-lighthouse-service: run as lower privilege user
Date: Thu, 23 Oct 2025 11:15:14 +0000
Message-ID: <454855.patch.9f316d886cdf@nixpkgs.nixlore.dev>
In-Reply-To: <454855@nixpkgs.nixlore.dev>
References: <454855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454855/commits/9f316d886cdfb82abdb8eefb8e40773c8a4ca033
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/nebula-lighthouse-service.nix   | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/networking/nebula-lighthouse-service.nix b/nixos/modules/services/networking/nebula-lighthouse-service.nix
index 0c747129d447..cd9371cba2ae 100644
--- a/nixos/modules/services/networking/nebula-lighthouse-service.nix
+++ b/nixos/modules/services/networking/nebula-lighthouse-service.nix
@@ -6,6 +6,8 @@
 }:
 
 let
+  inherit (lib) types;
+
   cfg = config.services.nebula-lighthouse-service;
   settingsFormat = pkgs.formats.yaml { };
 in
@@ -13,6 +15,14 @@ in
 
   options.services.nebula-lighthouse-service = {
     enable = lib.mkEnableOption "nebula-lighthouse-service";
+    user = lib.mkOption {
+      type = types.str;
+      default = "nebula-lighthouse";
+      description = ''
+        The user and group to run nebula-lighthouse-service as.
+      '';
+      example = "nebula-lighthouse";
+    };
     settings = lib.mkOption {
       type = settingsFormat.type;
       default = { };
@@ -50,8 +60,16 @@ in
         Restart = "always";
         ExecStart = "${pkgs.nebula-lighthouse-service}/bin/nebula-lighthouse-service";
         StateDirectory = "nebula-lighthouse-service";
+        User = cfg.user;
+        Group = cfg.user;
       };
     };
+    users.users.${cfg.user} = {
+      group = cfg.user;
+      description = "nebula-lighthouse-service user";
+      isSystemUser = true;
+    };
+    users.groups.${cfg.user} = { };
   };
   meta.maintainers = with lib.maintainers; [
     bloominstrong
