From: "Artem Sheremet" <dot.doom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudflared: Add option edgeIPVersion
Date: Fri, 14 Nov 2025 20:29:07 +0000
Message-ID: <461695.patch.6c942638cd44@nixpkgs.nixlore.dev>
In-Reply-To: <461695@nixpkgs.nixlore.dev>
References: <461695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461695/commits/6c942638cd449a3d6d608e9f0e6f3a11f96a577d
X-GitHub-Login: dotdoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloudflared defaults to edge-ip-version of 4, which is pretty
conservative, and does not work at all in IPv6-only environments.
---
 .../services/networking/cloudflared.nix       | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index 4ba6a631a733..68aafb78fac8 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -282,6 +282,31 @@ in
                   "*.anotherone.com" = "http://localhost:80";
                 };
               };
+
+              edgeIPVersion = lib.mkOption {
+                type =
+                  with lib.types;
+                  nullOr (enum [
+                    "4"
+                    "6"
+                    "auto"
+                  ]);
+                description = ''
+                  Specifies the IP address version (IPv4 or IPv6) used to
+                  establish a connection between `cloudflared` and the
+                  Cloudflare global network.
+
+                  The value `auto` relies on the host operating system to
+                  determine which IP version to select. The first IP version
+                  returned from the DNS resolution of the region lookup will be
+                  used as the primary set. In dual IPv6 and IPv4 network setups,
+                  `cloudflared` will separate the IP versions into two address
+                  sets that will be used to fallback in connectivity failure
+                  scenarios.
+                '';
+                default = null;
+                example = "auto";
+              };
             };
           }
         )
@@ -372,7 +397,11 @@ in
           ]
           ++ (lib.optional (certFile != null) "cert.pem:${certFile}");
 
-          ExecStart = "${cfg.package}/bin/cloudflared tunnel --config=${mkConfigFile} --no-autoupdate run";
+          ExecStart = "${cfg.package}/bin/cloudflared tunnel --config=${mkConfigFile}${
+            lib.optionalString (
+              tunnel.edgeIPVersion != null
+            ) " --edge-ip-version=${lib.escapeShellArg tunnel.edgeIPVersion}"
+          } --no-autoupdate run";
           Restart = "on-failure";
           DynamicUser = true;
         };
