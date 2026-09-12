From: "Lev" <10231176+levtoji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: fix qsv device path written to encoding.xml
Date: Sat, 12 Sep 2026 17:05:07 +0000
Message-ID: <562643.patch.95d846d364ce@nixpkgs.nixlore.dev>
In-Reply-To: <562643@nixpkgs.nixlore.dev>
References: <562643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562643/commits/95d846d364ceb63c1af0233f5b579cf10e7699f0
X-GitHub-Login: levtoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `hardwareAcceleration.type == "qsv"` branch wrote the configured
device path into an `<OpenclDevice>` XML element. Jellyfin's
EncodingOptions model (MediaBrowser.Model/Configuration/EncodingOptions.cs)
has no such property -- only `VaapiDevice` and `QsvDevice` exist for
device paths -- so the element is silently ignored on load and the
QSV device is never actually configured, even though
`hardwareAcceleration.device` is set.

Write `<QsvDevice>` instead, matching the `vaapi` branch's handling
of `<VaapiDevice>` right above it.

Add a `machineWithQsvTranscoding` node to the jellyfin NixOS test,
mirroring the existing vaapi coverage, asserting on
`/System/Configuration/encoding` that `QsvDevice` is actually set --
this would have caught the bug (the field was previously always
absent from the response). Ran the full updated test locally
(`nix build` on `pkgs.testers.runNixOSTest`); all subtests pass,
including the new one.

Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
---
 nixos/modules/services/misc/jellyfin.nix |  2 +-
 nixos/tests/jellyfin.nix                 | 38 ++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7a6c5dae8536..7859144c81ae 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -48,7 +48,7 @@ let
       ) "<VaapiDevice>${escapeXML cfg.hardwareAcceleration.device}</VaapiDevice>"}
       ${optionalString (
         cfg.hardwareAcceleration.type == "qsv" && cfg.hardwareAcceleration.device != null
-      ) "<OpenclDevice>${escapeXML cfg.hardwareAcceleration.device}</OpenclDevice>"}
+      ) "<QsvDevice>${escapeXML cfg.hardwareAcceleration.device}</QsvDevice>"}
       <EncodingThreadCount>${
         if cfg.transcoding.threadCount != null then toString cfg.transcoding.threadCount else "-1"
       }</EncodingThreadCount>
diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
index 28862828618d..3c89460ff18c 100644
--- a/nixos/tests/jellyfin.nix
+++ b/nixos/tests/jellyfin.nix
@@ -48,6 +48,19 @@
       virtualisation.diskSize = 3 * 1024;
     };
 
+    machineWithQsvTranscoding = {
+      services.jellyfin = {
+        enable = true;
+        hardwareAcceleration = {
+          enable = true;
+          type = "qsv";
+          device = "/dev/dri/renderD128";
+        };
+      };
+      environment.systemPackages = with pkgs; [ ffmpeg ];
+      virtualisation.diskSize = 3 * 1024;
+    };
+
     machineWithForceConfig = {
       services.jellyfin = {
         enable = true;
@@ -186,6 +199,31 @@
           assert "hevc" in decoding_codecs, f"hevc should be in HardwareDecodingCodecs, got {decoding_codecs}"
           assert "vp9" in decoding_codecs, f"vp9 should be in HardwareDecodingCodecs, got {decoding_codecs}"
 
+      # Regression test: the qsv branch used to write the device path to a
+      # nonexistent <OpenclDevice> XML element, which Jellyfin silently
+      # ignores, instead of <QsvDevice> (see MediaBrowser.Model/Configuration/
+      # EncodingOptions.cs upstream, which has no OpenclDevice property).
+      with subtest("QSV hardware acceleration configuration"):
+          wait_for_jellyfin(machineWithQsvTranscoding)
+
+          machineWithQsvTranscoding.succeed("systemctl show jellyfin.service --property=DeviceAllow | grep '/dev/dri/renderD128 rw'")
+
+          machineWithQsvTranscoding.wait_until_succeeds(api_get("/Startup/Configuration"))
+          machineWithQsvTranscoding.succeed(api_get("/Startup/FirstUser"))
+          machineWithQsvTranscoding.succeed(api_post("/Startup/Complete"))
+
+          qsv_auth_result = json.loads(machineWithQsvTranscoding.succeed(
+              api_post("/Users/AuthenticateByName", "${payloads.auth}")
+          ))
+          qsv_token = qsv_auth_result["AccessToken"]
+
+          qsv_config = json.loads(machineWithQsvTranscoding.succeed(
+              f"curl --fail 'http://localhost:8096/System/Configuration/encoding' -H 'Authorization:MediaBrowser Client=\"Test\", DeviceId=\"test\", Token={qsv_token}'"
+          ))
+
+          assert qsv_config.get("HardwareAccelerationType") == "qsv", f"Hardware acceleration type: expected 'qsv', got '{qsv_config.get('HardwareAccelerationType')}'"
+          assert qsv_config.get("QsvDevice") == "/dev/dri/renderD128", f"QSV device: expected '/dev/dri/renderD128', got '{qsv_config.get('QsvDevice')}'"
+
 
       with machine.nested("Wizard completes"):
           machine.wait_until_succeeds(api_get("/Startup/Configuration"))
