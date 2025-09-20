From: "Jason Elie Bou Kheir" <5115126+jasonboukheir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add authHeader option in ttyd configuration
Date: Sat, 20 Sep 2025 16:43:23 +0000
Message-ID: <444691.patch.918d2cd05b61@nixpkgs.nixlore.dev>
In-Reply-To: <444691@nixpkgs.nixlore.dev>
References: <444691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444691/commits/918d2cd05b6135fb5ba5b76cc8cbc959f28d83d8
X-GitHub-Login: jasonboukheir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/ttyd.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
index 01baa3b22fa3..5ec9cb232554 100644
--- a/nixos/modules/services/web-servers/ttyd.nix
+++ b/nixos/modules/services/web-servers/ttyd.nix
@@ -67,6 +67,10 @@ let
   ++ [
     "--debug"
     (toString cfg.logLevel)
+  ]
+  ++ optionals (cfg.authHeader != null) [
+    "--auth-header"
+    cfg.authHeader
   ];
 
 in
@@ -99,6 +103,15 @@ in
         description = "Network interface to bind.";
       };
 
+      authHeader = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          HTTP Header name for auth proxy. This will configure ttyd to let a HTTP
+          reverse proxy handle authentication.
+        '';
+      };
+
       username = mkOption {
         type = types.nullOr types.str;
         default = null;
