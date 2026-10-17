From: "prophetofxenu" <xenu@prophetofxenu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fluentd: add environmentFile option
Date: Sat, 17 Oct 2026 01:07:56 +0000
Message-ID: <575059.patch.b9a15e585791@nixpkgs.nixlore.dev>
In-Reply-To: <575059@nixpkgs.nixlore.dev>
References: <575059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575059/commits/b9a15e585791e25289382a2969e214b7f856e415
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/fluentd.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/logging/fluentd.nix b/nixos/modules/services/logging/fluentd.nix
index 85f70a855723..6cf9e09a7859 100644
--- a/nixos/modules/services/logging/fluentd.nix
+++ b/nixos/modules/services/logging/fluentd.nix
@@ -33,6 +33,16 @@ in
           there available in your config.
         '';
       };
+
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.externalPath;
+        default = null;
+        description = ''
+          The path to an environment file to pass to the service. Environment variables can be referenced
+          in the fluentd config with `#{ENV['YOUR_ENV_VARIABLE']}` syntax.
+        '';
+        example = "/etc/fluentd/fluentd.env";
+      };
     };
   };
 
@@ -45,6 +55,7 @@ in
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/fluentd -c ${pkgs.writeText "fluentd.conf" cfg.config} ${pluginArgs}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
       };
     };
   };
