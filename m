From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/prometheus-libvirt-exporter: add libvirtd group
Date: Fri, 09 Jan 2026 14:32:53 +0000
Message-ID: <478425.patch.42b7af82a5c9@nixpkgs.nixlore.dev>
In-Reply-To: <478425@nixpkgs.nixlore.dev>
References: <478425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478425/commits/42b7af82a5c9676a7937e6ce41ca284f6640e122
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the libvirtd group to the exporter's user so it can access the
libvirt socket.
---
 nixos/modules/services/monitoring/prometheus/exporters.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 2d11e03d07de..d3298742772c 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -324,6 +324,7 @@ let
           description = "Prometheus ${name} exporter service user";
           isSystemUser = true;
           inherit (conf) group;
+          extraGroups = mkIf (name == "libvirt") [ "libvirtd" ];
         }
       );
       users.groups = mkMerge [
