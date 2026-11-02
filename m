From: "Parker Rowe" <parker@prowe.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/immich-public-proxy: add publicBaseUrl option
Date: Mon, 02 Nov 2026 22:58:30 +0000
Message-ID: <582449.patch.110cd3b6abcc@nixpkgs.nixlore.dev>
In-Reply-To: <582449@nixpkgs.nixlore.dev>
References: <582449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582449/commits/110cd3b6abcc8cbd864c39ae0e347f9b20bb291a
X-GitHub-Login: parkuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPP reads PUBLIC_BASE_URL to build absolute URLs such as og:image preview
metadata, and otherwise derives it from the host header of each request.
Add an optional setting so it can be pinned without hand-editing the
systemd unit's environment. It defaults to null so the multi-domain use
case keeps working.

Also set it in the test and check that it ends up in og:image.

Closes #429753
---
 .../services/web-apps/immich-public-proxy.nix      | 14 ++++++++++++++
 nixos/tests/web-apps/immich-public-proxy.nix       |  6 +++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich-public-proxy.nix b/nixos/modules/services/web-apps/immich-public-proxy.nix
index db632699d7a3..792680e4f254 100644
--- a/nixos/modules/services/web-apps/immich-public-proxy.nix
+++ b/nixos/modules/services/web-apps/immich-public-proxy.nix
@@ -24,6 +24,17 @@ in
       description = "URL of the Immich instance";
     };
 
+    publicBaseUrl = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "https://photos.example.com";
+      description = ''
+        The public URL of IPP, used to generate absolute URLs such as the `og:image` preview metadata.
+        If unset, IPP derives it from the host header of each request, which is what you want when serving
+        the same instance under multiple domains.
+      '';
+    };
+
     port = mkOption {
       type = types.port;
       default = 3000;
@@ -78,6 +89,9 @@ in
         IMMICH_URL = cfg.immichUrl;
         IPP_PORT = toString cfg.port;
         IPP_CONFIG = "${format.generate "config.json" cfg.settings}";
+      }
+      // lib.optionalAttrs (cfg.publicBaseUrl != null) {
+        PUBLIC_BASE_URL = cfg.publicBaseUrl;
       };
       serviceConfig = {
         ExecStart = lib.getExe cfg.package;
diff --git a/nixos/tests/web-apps/immich-public-proxy.nix b/nixos/tests/web-apps/immich-public-proxy.nix
index 8cb3d164846c..5431e78c1012 100644
--- a/nixos/tests/web-apps/immich-public-proxy.nix
+++ b/nixos/tests/web-apps/immich-public-proxy.nix
@@ -28,6 +28,7 @@
         enable = true;
         immichUrl = "http://localhost:2283";
         port = 8002;
+        publicBaseUrl = "https://photos.example.com";
         settings.ipp.responseHeaders."X-NixOS" = "Rules";
         upload.enable = true;
       };
@@ -105,8 +106,11 @@
     """ % share_key)
 
     # Access the share through the proxy
-    machine.succeed("""
+    res = machine.succeed("""
       curl -sf http://localhost:8002/share/%s
     """ % share_key)
+
+    # publicBaseUrl should be used for absolute URLs instead of the request's host
+    assert 'property="og:image" content="https://photos.example.com/share/' in res, res
   '';
 }
