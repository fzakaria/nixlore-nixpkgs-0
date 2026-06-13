From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart: Add extraConfig option
Date: Sat, 13 Jun 2026 21:43:38 +0000
Message-ID: <531484.patch.39d657773ced@nixpkgs.nixlore.dev>
In-Reply-To: <531484@nixpkgs.nixlore.dev>
References: <531484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531484/commits/39d657773cedb294e2d91771eb7f184576195f14
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Especially useful for custom patterns such as conditions.
---
 nixos/modules/services/mail/stalwart.nix | 18 +++++++++++++++++-
 nixos/tests/stalwart/stalwart-config.nix |  6 ++++++
 nixos/tests/stalwart/stalwart.nix        |  1 +
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index 4e596ad3e572..93f5d5019d18 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -7,7 +7,9 @@
 let
   cfg = config.services.stalwart;
   configFormat = pkgs.formats.toml { };
-  configFile = configFormat.generate "stalwart.toml" cfg.settings;
+  configFile = pkgs.writers.writeText "stalwart-mail.toml" (
+    (lib.readFile (configFormat.generate "stalwart-mail-generated.toml" cfg.settings)) + cfg.extraConfig
+  );
   useLegacyStorage = lib.versionOlder cfg.stateVersion "24.11";
   pre2605 = lib.versionOlder cfg.stateVersion "26.05";
   stalwartIdentifier = if pre2605 then "stalwart-mail" else "stalwart";
@@ -103,6 +105,20 @@ in
         user_admin_password = "/run/keys/stalwart_admin_password";
       };
     };
+    extraConfig = lib.mkOption {
+      description = ''
+        Settings to append to the end of the configuration file.
+        Especially useful for non-standard TOML patterns such as conditions (see example).
+      '';
+      type = lib.types.lines;
+      default = "";
+      example = ''
+        [auth.dkim]
+        sign = [ { if = "listener != 'smtp'", then = "['rsa', 'ed25519']" },
+                  { "else" = false } ]
+        verify = "relaxed"
+      '';
+    };
 
   };
 
diff --git a/nixos/tests/stalwart/stalwart-config.nix b/nixos/tests/stalwart/stalwart-config.nix
index 399b527ea1d4..807f80d529d0 100644
--- a/nixos/tests/stalwart/stalwart-config.nix
+++ b/nixos/tests/stalwart/stalwart-config.nix
@@ -79,6 +79,12 @@ in
         ];
       };
     };
+
+    extraConfig = ''
+      [server.listener.http-extra]
+      bind = ["[::]:8888"]
+      protocol = "http"
+    '';
   };
 
 }
diff --git a/nixos/tests/stalwart/stalwart.nix b/nixos/tests/stalwart/stalwart.nix
index dd47543eea90..1aa23d32feec 100644
--- a/nixos/tests/stalwart/stalwart.nix
+++ b/nixos/tests/stalwart/stalwart.nix
@@ -74,6 +74,7 @@ in
 
       main.succeed("test -d /var/cache/stalwart-mail/STALWART_WEBADMIN || test -d /var/cache/stalwart/STALWART_WEBADMIN")
       main.succeed("curl --fail http://localhost")
+      main.succeed("curl --fail http://localhost:8888")
     '';
 
   meta = {
