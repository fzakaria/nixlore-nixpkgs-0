From: "Glen Huang" <me@glenhuang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: add dns option
Date: Mon, 04 Aug 2025 07:54:22 +0000
Message-ID: <430850.patch.a75a619bc471@nixpkgs.nixlore.dev>
In-Reply-To: <430850@nixpkgs.nixlore.dev>
References: <430850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430850/commits/a75a619bc471ca0b4b3707a6d9dc9769ed8856d5
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not using networking.nameservers directly. This makes chaining DNS resolvers much easier.
---
 nixos/modules/system/boot/resolved.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index bf72d2f2747f..86c965b26e21 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -13,9 +13,7 @@ let
 
   resolvedConf = ''
     [Resolve]
-    ${optionalString (
-      config.networking.nameservers != [ ]
-    ) "DNS=${concatStringsSep " " config.networking.nameservers}"}
+    ${optionalString (cfg.dns != [ ]) "DNS=${concatStringsSep " " cfg.dns}"}
     ${optionalString (cfg.fallbackDns != null) "FallbackDNS=${concatStringsSep " " cfg.fallbackDns}"}
     ${optionalString (cfg.domains != [ ]) "Domains=${concatStringsSep " " cfg.domains}"}
     LLMNR=${cfg.llmnr}
@@ -39,6 +37,19 @@ in
       '';
     };
 
+    services.resolved.dns = mkOption {
+      default = config.networking.nameservers;
+      defaultText = literalExpression "config.networking.nameservers";
+      example = [
+        "8.8.8.8"
+        "2001:4860:4860::8844"
+      ];
+      type = types.listOf types.str;
+      description = ''
+        A space-separated list of IPv4 and IPv6 addresses to use as system DNS servers.
+      '';
+    };
+
     services.resolved.fallbackDns = mkOption {
       default = null;
       example = [
