From: "Antonis Kotronakis" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tsidp: add advertiseTags/loginServer options
Date: Tue, 01 Dec 2026 23:33:54 +0000
Message-ID: <596336.patch.85401809c0eb@nixpkgs.nixlore.dev>
In-Reply-To: <596336@nixpkgs.nixlore.dev>
References: <596336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596336/commits/85401809c0ebf7f4ad5676b9b830f3eaee58920f
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tsidp.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/services/security/tsidp.nix b/nixos/modules/services/security/tsidp.nix
index 5d1a32522875..631ab6bcacfb 100644
--- a/nixos/modules/services/security/tsidp.nix
+++ b/nixos/modules/services/security/tsidp.nix
@@ -21,6 +21,8 @@ let
     bool
     enum
     nullOr
+    listOf
+    strMatching
     ;
 
   stateDir = "/var/lib/tsidp";
@@ -96,6 +98,24 @@ in
         '';
       };
 
+      advertiseTags = mkOption {
+        type = nullOr (listOf (strMatching "tag:[A-Za-z][A-Za-z0-9-]*"));
+        default = null;
+        example = [ "tag:tsidp" ];
+        description = ''
+          Tags to advertise. Required when using OAuth client secrets.
+        '';
+      };
+
+      loginServer = mkOption {
+        type = nullOr (strMatching "https?://.+");
+        default = null;
+        example = "https://headscale.example.com";
+        description = ''
+          Base URL of a non-Tailscale control server (e.g. Headscale). Must be an http(s) URL.
+        '';
+      };
+
       logLevel = mkOption {
         type = enum [
           "debug"
@@ -172,6 +192,8 @@ in
                 use-local-tailscaled = cfg.settings.useLocalTailscaled;
                 funnel = cfg.settings.enableFunnel;
                 enable-sts = cfg.settings.enableSts;
+                advertise-tags = lib.mapNullable (lib.concatStringsSep ",") cfg.settings.advertiseTags;
+                login-server = cfg.settings.loginServer;
                 log = cfg.settings.logLevel;
                 debug-all-requests = cfg.settings.debugAllRequests;
                 debug-tsnet = cfg.settings.debugTsnet;
