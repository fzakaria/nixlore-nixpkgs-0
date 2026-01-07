From: "Edwin Mackenzie-Owen" <edwin.mowen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/headscale: fix service not starting due to missing nameservers
Date: Wed, 07 Jan 2026 19:26:47 +0000
Message-ID: <477843.patch.aa65a5eaedf1@nixpkgs.nixlore.dev>
In-Reply-To: <477843@nixpkgs.nixlore.dev>
References: <477843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477843/commits/aa65a5eaedf1392110b9a62905cc063aaa8cd3f4
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since v0.26.0 [^1], Headscale overrides clients' local DNS settings by
default and therefore requires the configuration to provide a list of
nameservers to pass to them [^2][^3].

This commit exposes the dns.override_local_dns setting using the default
from upstream and validates that the required nameservers are provided
if it's enabled.

[^1]: https://github.com/juanfont/headscale/releases/tag/v0.26.0
[^2]: https://github.com/juanfont/headscale/pull/2438
[^3]: https://github.com/juanfont/headscale/pull/2640
      provide clients access to the local system's network in any way.
---
 nixos/modules/services/networking/headscale.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 4291eae7f4f8..581c9c4984fd 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -319,6 +319,15 @@ in
                 example = "tailnet.example.com";
               };
 
+              override_local_dns = lib.mkOption {
+                type = lib.types.bool;
+                default = true;
+                description = ''
+                  Whether to [override clients' DNS servers](https://tailscale.com/kb/1054/dns#override-dns-servers).
+                '';
+                example = false;
+              };
+
               nameservers = {
                 global = lib.mkOption {
                   type = lib.types.listOf lib.types.str;
@@ -584,6 +593,10 @@ in
         assertion = with cfg.settings; dns.magic_dns -> dns.base_domain != "";
         message = "dns.base_domain must be set when using MagicDNS";
       }
+      {
+        assertion = with cfg.settings; dns.override_local_dns -> dns.nameservers.global != [ ];
+        message = "dns.nameservers.global must be set when overriding local DNS";
+      }
       (assertRemovedOption [ "settings" "acl_policy_path" ] "Use `policy.path` instead.")
       (assertRemovedOption [ "settings" "db_host" ] "Use `database.postgres.host` instead.")
       (assertRemovedOption [ "settings" "db_name" ] "Use `database.postgres.name` instead.")
