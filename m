From: "Ketan Vijayvargiya" <vijayvar@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ersatztv: fix streaming with the default Next engine
Date: Sun, 01 Nov 2026 02:03:51 +0000
Message-ID: <581614.patch.3e1443c6ae0e@nixpkgs.nixlore.dev>
In-Reply-To: <581614@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614/commits/3e1443c6ae0e05fe14ee17059ae64cfba2b2cc25
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 26.11.0, ErsatzTV migrates all channels to the Next streaming engine and
uses it for new channels. It looks for ersatztv-channel in ETV_NEXT_FOLDER,
falling back to the directory of its own executable. Upstream's Docker image
and release archives ship the two together, but in nixpkgs that directory is
ErsatzTV's own store path, which doesn't contain ersatztv-channel, so channels
on the Next engine could not stream.

Point ETV_NEXT_FOLDER at ersatztv-next, and extend the NixOS test to check
that ErsatzTV finds the engine and that ersatztv-next serves a channel.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/ersatztv.nix             | 39 +++++++++++++++++++++++++++-
 pkgs/by-name/er/ersatztv/package.nix |  5 ++++
 2 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/ersatztv.nix b/nixos/tests/ersatztv.nix
index 5857e7bb1800..9066d520294a 100644
--- a/nixos/tests/ersatztv.nix
+++ b/nixos/tests/ersatztv.nix
@@ -8,7 +8,10 @@
     { ... }:
     {
       services.ersatztv.enable = true;
-      environment.systemPackages = [ pkgs.jq ];
+      environment.systemPackages = [
+        pkgs.ffmpeg
+        pkgs.jq
+      ];
     };
   nodes.reconfigured =
     { ... }:
@@ -25,6 +28,7 @@
     let
       basicIp = (lib.head nodes.basic.networking.interfaces.eth1.ipv4.addresses).address;
       reconfiguredIp = (lib.head nodes.reconfigured.networking.interfaces.eth1.ipv4.addresses).address;
+      next = pkgs.ersatztv-next;
     in
     ''
       def api_key(machine):
@@ -41,6 +45,39 @@
       basic_key = api_key(basic)
       basic.succeed(api_get("http://localhost:8409/api/sessions", basic_key))
 
+      with subtest("ErsatzTV finds the Next streaming engine"):
+          # ErsatzTV logs "n/a" when it can't run ersatztv-channel
+          basic.wait_until_succeeds(
+              "journalctl -u ersatztv.service | grep 'ErsatzTV Next version ${next.version}'"
+          )
+
+      with subtest("ErsatzTV Next serves a channel standalone"):
+          basic.succeed(
+              "mkdir -p /tmp/next/videos",
+              "ffmpeg -loglevel error -f lavfi -i testsrc2=duration=10:size=640x360:rate=30"
+              + " -f lavfi -i sine=frequency=440:duration=10 -c:v libx264 -c:a aac -shortest"
+              + " /tmp/next/videos/test.mp4",
+              "${lib.getExe next} add-lineup /tmp/next/config/lineup.json --channels 1",
+              "sed -i 's/\"0.0.0.0\"/\"127.0.0.1\"/; s/8409/8410/' /tmp/next/config/lineup.json",
+              # the default 1080p output is slow to transcode without KVM
+              "jq '.normalization.video.width = 640 | .normalization.video.height = 360'"
+              + " /tmp/next/config/channels/1/channel.json > /tmp/next/channel.json",
+              "mv /tmp/next/channel.json /tmp/next/config/channels/1/channel.json",
+              "${next}/bin/ersatztv-playout-generator --lineup /tmp/next/config/lineup.json"
+              + " --channel 1 --content-folder /tmp/next/videos",
+          )
+          basic.succeed("systemd-run --unit ersatztv-next ${lib.getExe next} /tmp/next/config/lineup.json")
+          basic.wait_for_open_port(8410)
+          basic.succeed("curl --fail http://127.0.0.1:8410/channels.m3u | grep -F 'channel/1.m3u8'")
+          basic.succeed("curl --fail http://127.0.0.1:8410/xmltv.xml | grep -F '<title>test</title>'")
+          # the first request starts the channel; it answers 503 until the first segments exist
+          basic.wait_until_succeeds("curl --fail http://127.0.0.1:8410/channel/1.m3u8", timeout=600)
+          segment = basic.wait_until_succeeds(
+              "curl --fail http://127.0.0.1:8410/session/1/live.m3u8 | grep -m1 '\\.ts$'"
+          ).strip()
+          basic.succeed(f"curl --fail -o /tmp/next/segment.ts http://127.0.0.1:8410/session/1/{segment}")
+          basic.succeed("ffprobe -v error -select_streams v:0 -show_entries stream=codec_name /tmp/next/segment.ts | grep h264")
+
       reconfigured.wait_for_unit("ersatztv.service")
       reconfigured.wait_for_open_port(8123)
       reconfigured_key = api_key(reconfigured)
diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index 14b4fa898ec3..d8a24edcff12 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   dotnetCorePackages,
   buildDotnetModule,
+  ersatztv-next,
   ffmpeg,
   which,
 }:
@@ -46,6 +47,10 @@ buildDotnetModule rec {
       ffmpeg
       which
     ]}"
+    # ETV otherwise looks for ersatztv-channel next to its own executable
+    "--set-default"
+    "ETV_NEXT_FOLDER"
+    "${ersatztv-next}/bin"
   ];
 
   passthru.updateScript = ./update.sh;
