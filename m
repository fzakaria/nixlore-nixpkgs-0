From: "Adrian Perez" <adrian@adrianperez.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: disable preinstall when `declarativePlugins` is used
Date: Sat, 01 Nov 2025 23:57:28 +0000
Message-ID: <457671.patch.83c65007f824@nixpkgs.nixlore.dev>
In-Reply-To: <457671@nixpkgs.nixlore.dev>
References: <457671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457671/commits/83c65007f8245bc0dc2afc4960b520d743216d72
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #445194
---
 nixos/modules/services/monitoring/grafana.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 46da20bec8ad..40325bfddda3 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -1300,6 +1300,18 @@ in
               type = types.bool;
             };
           };
+
+          plugins = {
+            preinstall_disabled = mkOption {
+              description = ''
+                When set to `true`, disables the Background Plugin Installer, which runs before Grafana starts.
+                This component causes issues with `declarativePlugins` and is disabled by default if those are used.
+              '';
+              default = cfg.declarativePlugins != null;
+              defaultText = literalExpression "cfg.declarativePlugins != null";
+              type = types.bool;
+            };
+          };
         };
       };
     };
