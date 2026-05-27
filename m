From: "Sophia Hage" <sophia@sophiah.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add location.prependConfig option
Date: Wed, 27 May 2026 20:30:40 +0000
Message-ID: <524996.patch.a187ee49dba2@nixpkgs.nixlore.dev>
In-Reply-To: <524996@nixpkgs.nixlore.dev>
References: <524996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524996/commits/a187ee49dba2ccfe18d97fc4400f1426267ab7f5
X-GitHub-Login: SophiaH67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix      | 1 +
 .../services/web-servers/nginx/location-options.nix       | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 73efd441d23d..8652a0e53938 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -511,6 +511,7 @@ let
     concatStringsSep "\n" (
       map (config: ''
         location ${config.location} {
+          ${optionalString (config.prependConfig != null) config.prependConfig}
           ${optionalString (
             config.proxyPass != null && !cfg.proxyResolveWhileRunning
           ) "proxy_pass ${config.proxyPass};"}
diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
index 3a13291addd1..398f64511bcf 100644
--- a/nixos/modules/services/web-servers/nginx/location-options.nix
+++ b/nixos/modules/services/web-servers/nginx/location-options.nix
@@ -158,5 +158,13 @@ with lib;
         Enable recommended uwsgi settings.
       '';
     };
+
+    prependConfig = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        These lines go to the beginning of the location verbatim.
+      '';
+    };
   };
 }
