From: "Parker Rowe" <parker@prowe.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/immich-public-proxy: add upload service
Date: Sun, 25 Oct 2026 22:30:00 +0000
Message-ID: <579003.patch.43cec18649a3@nixpkgs.nixlore.dev>
In-Reply-To: <579003@nixpkgs.nixlore.dev>
References: <579003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579003/commits/43cec18649a3de917f7312cb290ff7d861ba4add
X-GitHub-Login: parkuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPP 4 added an optional second program, immich-public-proxy-upload, that
lets visitors of a shared link send photos and videos into it. Add
services.immich-public-proxy.upload.{enable,port,openFirewall} to run it
as a second unit, sharing the settings and hardening of the proxy unit,
and extend the NixOS test to check that it is up and can reach Immich.
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../services/web-apps/immich-public-proxy.nix | 42 ++++++++++++++++++-
 nixos/tests/web-apps/immich-public-proxy.nix  |  6 +++
 3 files changed, 49 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index dd631b24b187..9e544e36fed0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -494,6 +494,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
+
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
 
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
diff --git a/nixos/modules/services/web-apps/immich-public-proxy.nix b/nixos/modules/services/web-apps/immich-public-proxy.nix
index 6f4bb22d5c4d..db632699d7a3 100644
--- a/nixos/modules/services/web-apps/immich-public-proxy.nix
+++ b/nixos/modules/services/web-apps/immich-public-proxy.nix
@@ -35,6 +35,26 @@ in
       description = "Whether to open the IPP port in the firewall";
     };
 
+    upload = {
+      enable = mkEnableOption ''
+        the IPP upload service, which lets visitors of a shared link send photos and videos into it.
+
+        The upload service must be reachable from the browser either under `/upload` on the same
+        hostname as IPP, or on a hostname of its own, in which case `settings.ipp.uploadUrl` must be set.
+        See <https://docs.ipp.nz/visitor-uploads>
+      '';
+      port = mkOption {
+        type = types.port;
+        default = 3001;
+        description = "The port that the upload service will listen on.";
+      };
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to open the upload service port in the firewall";
+      };
+    };
+
     settings = mkOption {
       type = types.submodule {
         freeformType = format.type;
@@ -42,6 +62,9 @@ in
       default = { };
       description = ''
         Configuration for IPP. See <https://github.com/alangrainger/immich-public-proxy/blob/main/README.md#additional-configuration> for options and defaults.
+
+        The upload service uses the same configuration, and reads only the `ipp.upload` options
+        (see <https://docs.ipp.nz/config/upload-service>) and a few shared ones.
       '';
     };
   };
@@ -91,7 +114,24 @@ in
       };
     };
 
-    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+    systemd.services.immich-public-proxy-upload = mkIf cfg.upload.enable {
+      description = "Immich public proxy upload service for letting visitors add photos to shared links";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = config.systemd.services.immich-public-proxy.environment // {
+        IPP_PORT = toString cfg.upload.port;
+      };
+      # Same hardening as the proxy itself
+      serviceConfig = config.systemd.services.immich-public-proxy.serviceConfig // {
+        ExecStart = lib.getExe' cfg.package "immich-public-proxy-upload";
+        SyslogIdentifier = "ipp-upload";
+        User = "ipp-upload";
+        Group = "ipp-upload";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts =
+      lib.optional cfg.openFirewall cfg.port ++ lib.optional cfg.upload.openFirewall cfg.upload.port;
   };
   meta.maintainers = with lib.maintainers; [ jaculabilis ];
 }
diff --git a/nixos/tests/web-apps/immich-public-proxy.nix b/nixos/tests/web-apps/immich-public-proxy.nix
index bd3cf7c5bc9c..8cb3d164846c 100644
--- a/nixos/tests/web-apps/immich-public-proxy.nix
+++ b/nixos/tests/web-apps/immich-public-proxy.nix
@@ -29,6 +29,7 @@
         immichUrl = "http://localhost:2283";
         port = 8002;
         settings.ipp.responseHeaders."X-NixOS" = "Rules";
+        upload.enable = true;
       };
 
       # TODO: Remove when PostgreSQL 17 is supported.
@@ -42,10 +43,15 @@
     machine.wait_for_unit("immich-public-proxy.service")
     machine.wait_for_open_port(2283)
     machine.wait_for_open_port(8002)
+    machine.wait_for_unit("immich-public-proxy-upload.service")
+    machine.wait_for_open_port(3001)
 
     # The proxy should be up
     machine.succeed("curl -sf http://localhost:8002")
 
+    # The upload service should be up and able to reach Immich
+    assert machine.succeed("curl -sf http://localhost:3001/healthcheck") == "upload-ok"
+
     # Verify the static assets are served
     machine.succeed("curl -sf http://localhost:8002/robots.txt")
     machine.succeed("curl -sf http://localhost:8002/share/static/style.css")
