From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services/prometheus-varnish-exporter: Adapt to changes in Varnish 7
Date: Sat, 17 Jan 2026 21:14:51 +0000
Message-ID: <481149.patch.c21f72e0629c@nixpkgs.nixlore.dev>
In-Reply-To: <481149@nixpkgs.nixlore.dev>
References: <481149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481149/commits/c21f72e0629c1948d6e483e699d4aee5961fc02b
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system Varnish service is no longer instanced by hostname or
configurable. We will default to the same hardcoded path which that
service uses. Nothing will change for anybody who was setting this value
already; this only affects people who wanted the default behavior.

If you have some curious hybrid setup which requires this exporter to
attach to Varnish 6, and this *wasn't* broken for you before because you
spliced nixpkgs commits somehow, then you will have to override the
default by setting `services.prometheus.exporters.varnish.instance` to
the correct directory. On one hand, I apologize for inconvenience; on
the other hand, surely this is the least weird part of such a setup!
---
 .../services/monitoring/prometheus/exporters/varnish.nix       | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/varnish.nix b/nixos/modules/services/monitoring/prometheus/exporters/varnish.nix
index b132122f253f..61f840d1d406 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/varnish.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/varnish.nix
@@ -57,8 +57,7 @@ in
     };
     instance = mkOption {
       type = types.nullOr types.str;
-      default = config.services.varnish.stateDir;
-      defaultText = lib.literalExpression "config.services.varnish.stateDir";
+      default = "/var/run/varnishd";
       description = ''
         varnishstat -n value.
       '';
