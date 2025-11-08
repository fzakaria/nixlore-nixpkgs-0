From: "Johann Hackler" <johann.hackler@fokus.fraunhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/opencloud-oidc-webfinger-proxy: init module
Date: Sat, 08 Nov 2025 17:40:38 +0000
Message-ID: <459819.patch.37b1f3378869@nixpkgs.nixlore.dev>
In-Reply-To: <459819@nixpkgs.nixlore.dev>
References: <459819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459819/commits/37b1f33788699a30d077f711bd79f6672a04099e
X-GitHub-Login: hajoha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../opencloud-oidc-webfinger-proxy.nix        | 76 +++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 nixos/modules/services/networking/opencloud-oidc-webfinger-proxy.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b7c5b0d507f9..e3235b0e12cb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1299,6 +1299,7 @@
   ./services/networking/oidentd.nix
   ./services/networking/oink.nix
   ./services/networking/onedrive.nix
+  ./services/networking/opencloud-oidc-webfinger-proxy.nix
   ./services/networking/openconnect.nix
   ./services/networking/opengfw.nix
   ./services/networking/openvpn.nix
diff --git a/nixos/modules/services/networking/opencloud-oidc-webfinger-proxy.nix b/nixos/modules/services/networking/opencloud-oidc-webfinger-proxy.nix
new file mode 100644
index 000000000000..d60c7808a609
--- /dev/null
+++ b/nixos/modules/services/networking/opencloud-oidc-webfinger-proxy.nix
@@ -0,0 +1,76 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.opencloudOidcWebfingerProxy;
+in
+{
+  options.services.opencloudOidcWebfingerProxy = {
+    enable = lib.mkEnableOption "opencloud-oidc-webfinger-proxy service";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      defaultText = "pkgs.opencloud-oidc-webfinger-proxy";
+      default = pkgs.callPackage /path/to/opencloud-oidc-webfinger-proxy.nix { };
+      description = "The package to use for the WebFinger proxy.";
+    };
+
+    listenPort = lib.mkOption {
+      type = lib.types.int;
+      default = 9210;
+      description = "Port on which the proxy listens.";
+    };
+
+    upstreamUrl = lib.mkOption {
+      type = lib.types.str;
+      example = "https://cloud.domain.com";
+      description = "Base URL of the real WebFinger endpoint (including schema)";
+    };
+
+    hrefPattern = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      example = "https://auth.domain.com/application/o/";
+      description = "The part of the href URL to be matched and replaced";
+    };
+
+    hrefReplacement = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      example = "https://auth.domain.com/application/o/";
+      description = "The base part to replace the matched pattern with";
+    };
+
+    defaultSuffix = lib.mkOption {
+      type = lib.types.str;
+      default = "opencloud";
+      example = "opencloud";
+      description = "Default issuer suffix when none is provided via header";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.opencloudOidcWebfingerProxy = {
+      description = "OpenCloud OIDC WebFinger Proxy";
+      after = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Environment = [
+          "PORT=${toString cfg.listenPort}"
+          "UPSTREAM_URL=${cfg.upstreamUrl}"
+          "HREF_PATTERN=${cfg.hrefPattern}"
+          "HREF_REPLACEMENT=${cfg.hrefReplacement}"
+          "DEFAULT_SUFFIX=${cfg.defaultSuffix}"
+        ];
+        ExecStart = "${cfg.package}/bin/opencloud-oidc-webfinger-proxy";
+        Restart = "on-failure";
+      };
+    };
+  };
+  meta.maintainers = with lib.maintainers; [ hajoha ];
+}
