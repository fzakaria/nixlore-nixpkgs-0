From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntpd-rs: set default log-level to warn
Date: Sat, 24 Jan 2026 19:40:22 +0000
Message-ID: <482149.c3795403121@nixpkgs.nixlore.dev>
In-Reply-To: <482149@nixpkgs.nixlore.dev>
References: <482149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482149#issuecomment-3795403121
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't work as intended. You should add the default to the existing ntpd-rs.settings in the config block below. e.g.

```diff
diff --git i/nixos/modules/services/networking/ntp/ntpd-rs.nix w/nixos/modules/services/networking/ntp/ntpd-rs.nix
index ef05262df21f..d68b7762805e 100644
--- i/nixos/modules/services/networking/ntp/ntpd-rs.nix
+++ w/nixos/modules/services/networking/ntp/ntpd-rs.nix
@@ -40,9 +40,7 @@ in
       type = lib.types.submodule {
         freeformType = format.type;
       };
-      default = {
-        observability.log-level = "warn";
-      };
+      default = { };
       description = ''
         Settings to write to {file}`ntp.toml`

@@ -72,6 +70,7 @@ in

     services.ntpd-rs.settings = {
       observability = {
+        log-level = lib.mkDefault "warn";
         observation-path = lib.mkDefault "/var/run/ntpd-rs/observe";
       };
       source = lib.mkIf cfg.useNetworkingTimeServers (

```
