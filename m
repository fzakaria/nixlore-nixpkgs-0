From: "Parker Rowe" <parker@prowe.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/immich-public-proxy: test the upload service
Date: Mon, 02 Nov 2026 22:58:31 +0000
Message-ID: <582449.patch.5c7e8f6bdec3@nixpkgs.nixlore.dev>
In-Reply-To: <582449@nixpkgs.nixlore.dev>
References: <582449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582449/commits/5c7e8f6bdec38bbcc43ef0cb1bddd9db50f8e9ee
X-GitHub-Login: parkuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boot with the upload service disabled, then switch to a specialisation
with it enabled. Check that the unit is absent before the switch, and
after it that the service is up, gets publicBaseUrl, and that an image
uploaded through a share that allows uploads is added to the album.
---
 nixos/tests/web-apps/immich-public-proxy.nix | 53 ++++++++++++++++----
 1 file changed, 44 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/web-apps/immich-public-proxy.nix b/nixos/tests/web-apps/immich-public-proxy.nix
index 5431e78c1012..0ea8e0fefd40 100644
--- a/nixos/tests/web-apps/immich-public-proxy.nix
+++ b/nixos/tests/web-apps/immich-public-proxy.nix
@@ -8,6 +8,7 @@
       environment.systemPackages = [
         pkgs.imagemagick
         pkgs.immich-cli
+        pkgs.jq
       ];
       services.immich = {
         enable = true;
@@ -29,8 +30,18 @@
         immichUrl = "http://localhost:2283";
         port = 8002;
         publicBaseUrl = "https://photos.example.com";
-        settings.ipp.responseHeaders."X-NixOS" = "Rules";
-        upload.enable = true;
+        settings.ipp = {
+          responseHeaders."X-NixOS" = "Rules";
+          # Keep the share cache TTL at its minimum so the test sees newly
+          # generated thumbnails promptly. The default (120s) would make the
+          # first proxy request cache an empty gallery for two minutes.
+          shareCacheTime = 1;
+        };
+      };
+
+      # The test boots into the read-only proxy and then switches to this
+      specialisation.withUpload.configuration = {
+        services.immich-public-proxy.upload.enable = true;
       };
 
       # TODO: Remove when PostgreSQL 17 is supported.
@@ -44,14 +55,13 @@
     machine.wait_for_unit("immich-public-proxy.service")
     machine.wait_for_open_port(2283)
     machine.wait_for_open_port(8002)
-    machine.wait_for_unit("immich-public-proxy-upload.service")
-    machine.wait_for_open_port(3001)
 
     # The proxy should be up
     machine.succeed("curl -sf http://localhost:8002")
 
-    # The upload service should be up and able to reach Immich
-    assert machine.succeed("curl -sf http://localhost:3001/healthcheck") == "upload-ok"
+    # The upload service is off by default
+    machine.fail("systemctl cat immich-public-proxy-upload.service")
+    machine.fail("curl -sf http://localhost:3001/healthcheck")
 
     # Verify the static assets are served
     machine.succeed("curl -sf http://localhost:8002/robots.txt")
@@ -85,6 +95,7 @@
     machine.succeed("immich upload -A '✨ Reproducible Moments ✨' /tmp/white.png")
     machine.succeed("magick -size 800x600 canvas:black /tmp/black.png")
     machine.succeed("immich upload -A '✨ Reproducible Moments ✨' /tmp/black.png")
+    machine.succeed("magick -size 800x600 canvas:red /tmp/red.png")
     res = machine.succeed("immich server-info")
     print(res)
 
@@ -94,9 +105,9 @@
     """ % token)
     album_id = json.loads(res)[0]['id']
 
-    # Create a shared link
+    # Create a shared link that allows uploads
     res = machine.succeed("""
-      curl -sf -H 'Cookie: immich_access_token=%s' --json '{ "albumId": "%s", "type": "ALBUM" }' http://localhost:2283/api/shared-links
+      curl -sf -H 'Cookie: immich_access_token=%s' --json '{ "albumId": "%s", "type": "ALBUM", "allowUpload": true }' http://localhost:2283/api/shared-links
     """ % (token, album_id))
     share_key = json.loads(res)['key']
 
@@ -105,12 +116,36 @@
       curl -sf http://localhost:2283/share/%s
     """ % share_key)
 
-    # Access the share through the proxy
+    # Access the share through the proxy. Immich generates thumbnails
+    # asynchronously and IPP hides assets until their thumbhash exists, so wait
+    # for at least one processed item before checking the preview metadata.
+    machine.wait_until_succeeds(
+      "curl -sf http://localhost:8002/share/%s | grep -qF 'property=\"og:image\"'" % share_key
+    )
     res = machine.succeed("""
       curl -sf http://localhost:8002/share/%s
     """ % share_key)
 
     # publicBaseUrl should be used for absolute URLs instead of the request's host
     assert 'property="og:image" content="https://photos.example.com/share/' in res, res
+
+    # Switch to the configuration with the upload service
+    machine.succeed("/run/current-system/specialisation/withUpload/bin/switch-to-configuration test")
+    machine.wait_for_unit("immich-public-proxy-upload.service")
+    machine.wait_for_open_port(3001)
+
+    # The upload service should be up and able to reach Immich
+    assert machine.succeed("curl -sf http://localhost:3001/healthcheck") == "upload-ok"
+
+    # It should be given publicBaseUrl too
+    machine.succeed("systemctl show immich-public-proxy-upload.service -p Environment | grep -F PUBLIC_BASE_URL=https://photos.example.com")
+
+    # Upload an image through the share, which should add it to the album
+    machine.succeed("""
+      curl -sf -X POST -H 'Content-Type: image/png' --data-binary @/tmp/red.png 'http://localhost:3001/share/%s/upload?filename=red.png'
+    """ % share_key)
+    machine.wait_until_succeeds("""
+      curl -sf -H 'Cookie: immich_access_token=%s' http://localhost:2283/api/albums/%s | jq -e '.assetCount == 3'
+    """ % (token, album_id))
   '';
 }
