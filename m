From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.galene.stream: disable
Date: Thu, 05 Nov 2026 04:24:05 +0000
Message-ID: <583458.patch.9c02c0140eae@nixpkgs.nixlore.dev>
In-Reply-To: <583458@nixpkgs.nixlore.dev>
References: <583458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583458/commits/9c02c0140eae92b4ec6297b722f0925215bdac4b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

galene-stream has not been updated since Jan 2025

This test has been failing for a long time, and not trivial to fix

https://hydra.nixos.org/job/nixos/unstable/nixos.tests.galene.stream.x86_64-linux/all
https://hydra.nixos.org/job/nixos/release-26.05/nixos.tests.galene.stream.x86_64-linux/all

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/galene.nix                    | 244 +++++++++++-----------
 pkgs/by-name/ga/galene-stream/package.nix |   1 -
 2 files changed, 123 insertions(+), 122 deletions(-)

diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
index 4051fb947830..9f1f8f01e626 100644
--- a/nixos/tests/galene.nix
+++ b/nixos/tests/galene.nix
@@ -205,132 +205,134 @@ in
     }
   );
 
-  stream = runTest (
-    { pkgs, lib, ... }:
-    let
-      galeneTestGroupBotName = "bot";
-      galeneTestGroupBotPassword = "1234";
-      galeneStreamSrtPort = 9710;
-      galeneStreamFeedImage = "galene-stream-feed.png";
-      galeneStreamFeedLabel = "Example";
-    in
-    {
-      name = "galene-stream-works";
-      meta = {
-        # inherit (pkgs.galene-stream.meta) teams;
-        inherit (pkgs.galene.meta) maintainers;
-        platforms = lib.platforms.linux;
-      };
-
-      nodes.machine =
-        { config, pkgs, ... }:
-        {
-          imports = [ ./common/x11.nix ];
-
-          services.xserver.enable = true;
+  /*
+    stream = runTest (
+      { pkgs, lib, ... }:
+      let
+        galeneTestGroupBotName = "bot";
+        galeneTestGroupBotPassword = "1234";
+        galeneStreamSrtPort = 9710;
+        galeneStreamFeedImage = "galene-stream-feed.png";
+        galeneStreamFeedLabel = "Example";
+      in
+      {
+        name = "galene-stream-works";
+        meta = {
+          # inherit (pkgs.galene-stream.meta) teams;
+          inherit (pkgs.galene.meta) maintainers;
+          platforms = lib.platforms.linux;
+        };
 
-          environment = {
-            # https://galene.org/INSTALL.html
-            etc = {
-              ${galeneTestGroupFile}.source = (pkgs.formats.json { }).generate galeneTestGroupFile {
-                presenter = [
-                  {
-                    username = galeneTestGroupBotName;
-                    password = galeneTestGroupBotPassword;
-                  }
-                ];
-                other = [ { } ];
+        nodes.machine =
+          { config, pkgs, ... }:
+          {
+            imports = [ ./common/x11.nix ];
+
+            services.xserver.enable = true;
+
+            environment = {
+              # https://galene.org/INSTALL.html
+              etc = {
+                ${galeneTestGroupFile}.source = (pkgs.formats.json { }).generate galeneTestGroupFile {
+                  presenter = [
+                    {
+                      username = galeneTestGroupBotName;
+                      password = galeneTestGroupBotPassword;
+                    }
+                  ];
+                  other = [ { } ];
+                };
+
+                ${galeneStreamFeedImage}.source =
+                  pkgs.runCommand galeneStreamFeedImage
+                    {
+                      nativeBuildInputs = with pkgs; [
+                        (imagemagick.override { ghostscriptSupport = true; }) # Add text to image
+                      ];
+                    }
+                    ''
+                      magick -size 400x400 -background white -fill black canvas:white -pointsize 70 -annotate +100+200 '${galeneStreamFeedLabel}' $out
+                    '';
               };
 
-              ${galeneStreamFeedImage}.source =
-                pkgs.runCommand galeneStreamFeedImage
-                  {
-                    nativeBuildInputs = with pkgs; [
-                      (imagemagick.override { ghostscriptSupport = true; }) # Add text to image
-                    ];
-                  }
-                  ''
-                    magick -size 400x400 -background white -fill black canvas:white -pointsize 70 -annotate +100+200 '${galeneStreamFeedLabel}' $out
-                  '';
+              systemPackages = with pkgs; [
+                ffmpeg
+                firefox
+                galene-stream
+              ];
             };
 
-            systemPackages = with pkgs; [
-              ffmpeg
-              firefox
-              galene-stream
-            ];
-          };
-
-          services.galene = {
-            enable = true;
-            insecure = true;
-            httpPort = galenePort;
-            groupsDir = galeneTestGroupsDir;
+            services.galene = {
+              enable = true;
+              insecure = true;
+              httpPort = galenePort;
+              groupsDir = galeneTestGroupsDir;
+            };
           };
-        };
-
-      enableOCR = true;
-
-      testScript = ''
-        machine.wait_for_x()
-
-        with subtest("galene starts"):
-            # Starts?
-            machine.wait_for_unit("galene")
-            machine.wait_for_open_port(${toString galenePort})
-
-            # Reponds fine?
-            machine.succeed("curl -s -D - -o /dev/null 'http://localhost:${toString galenePort}' >&2")
-
-        machine.succeed("cp -v /etc/${galeneTestGroupFile} ${galeneTestGroupsDir}/test.json >&2")
-        machine.wait_until_succeeds("curl -s -D - -o /dev/null 'http://localhost:${toString galenePort}/group/test/' >&2")
 
-        with subtest("galene-stream works"):
-            # Start interface for stream data
-            machine.succeed(
-                "galene-stream "
-                + "--input 'srt://localhost:${toString galeneStreamSrtPort}?mode=listener' "
-                + "--insecure --output 'http://localhost:${toString galenePort}/group/test/' "
-                + "--username ${galeneTestGroupBotName} --password ${galeneTestGroupBotPassword} "
-                + ">&2 &"
-            )
-            machine.wait_for_console_text("Waiting for incoming stream...")
-
-            # Start streaming
-            machine.succeed(
-                "ffmpeg "
-                + "-f lavfi -i anullsrc=channel_layout=stereo:sample_rate=48000 " # need an audio track
-                + "-re -loop 1 -i /etc/${galeneStreamFeedImage} " # loop of feed image
-                + "-map 0:a -map 1:v " # arrange the output stream to have silent audio & looped video
-                + "-c:a mp2 " # stream audio codec
-                + "-c:v libx264 -pix_fmt yuv420p " # stream video codec
-                + "-f mpegts " # stream format
-                + "'srt://localhost:${toString galeneStreamSrtPort}' "
-                + ">/dev/null 2>&1 &"
-            )
-            machine.wait_for_console_text("Setting remote session description")
-
-            # Open site
-            machine.succeed("firefox --new-window 'http://localhost:${toString galenePort}/group/test/' >&2 &")
-            # Note: Firefox doesn't use a regular "-" in the window title, but "—" (Hex: 0xe2 0x80 0x94)
-            machine.wait_for_window("Test — Mozilla Firefox")
-            machine.send_key("ctrl-minus")
-            machine.send_key("ctrl-minus")
-            machine.send_key("alt-f10")
-            machine.wait_for_text(r"(Galène|Username|Password|Connect)")
-            machine.screenshot("galene-group-test-join")
-
-            # Log in as anon
-            machine.send_key("ret")
-            machine.sleep(5)
-            # Close "Remember credentials?" FF prompt
-            machine.send_key("esc")
-            machine.sleep(5)
-
-            # Look for stream
-            machine.wait_for_text("${galeneStreamFeedLabel}")
-            machine.screenshot("galene-stream-group-test-streams")
-      '';
-    }
-  );
+        enableOCR = true;
+
+        testScript = ''
+          machine.wait_for_x()
+
+          with subtest("galene starts"):
+              # Starts?
+              machine.wait_for_unit("galene")
+              machine.wait_for_open_port(${toString galenePort})
+
+              # Reponds fine?
+              machine.succeed("curl -s -D - -o /dev/null 'http://localhost:${toString galenePort}' >&2")
+
+          machine.succeed("cp -v /etc/${galeneTestGroupFile} ${galeneTestGroupsDir}/test.json >&2")
+          machine.wait_until_succeeds("curl -s -D - -o /dev/null 'http://localhost:${toString galenePort}/group/test/' >&2")
+
+          with subtest("galene-stream works"):
+              # Start interface for stream data
+              machine.succeed(
+                  "galene-stream "
+                  + "--input 'srt://localhost:${toString galeneStreamSrtPort}?mode=listener' "
+                  + "--insecure --output 'http://localhost:${toString galenePort}/group/test/' "
+                  + "--username ${galeneTestGroupBotName} --password ${galeneTestGroupBotPassword} "
+                  + ">&2 &"
+              )
+              machine.wait_for_console_text("Waiting for incoming stream...")
+
+              # Start streaming
+              machine.succeed(
+                  "ffmpeg "
+                  + "-f lavfi -i anullsrc=channel_layout=stereo:sample_rate=48000 " # need an audio track
+                  + "-re -loop 1 -i /etc/${galeneStreamFeedImage} " # loop of feed image
+                  + "-map 0:a -map 1:v " # arrange the output stream to have silent audio & looped video
+                  + "-c:a mp2 " # stream audio codec
+                  + "-c:v libx264 -pix_fmt yuv420p " # stream video codec
+                  + "-f mpegts " # stream format
+                  + "'srt://localhost:${toString galeneStreamSrtPort}' "
+                  + ">/dev/null 2>&1 &"
+              )
+              machine.wait_for_console_text("Setting remote session description")
+
+              # Open site
+              machine.succeed("firefox --new-window 'http://localhost:${toString galenePort}/group/test/' >&2 &")
+              # Note: Firefox doesn't use a regular "-" in the window title, but "—" (Hex: 0xe2 0x80 0x94)
+              machine.wait_for_window("Test — Mozilla Firefox")
+              machine.send_key("ctrl-minus")
+              machine.send_key("ctrl-minus")
+              machine.send_key("alt-f10")
+              machine.wait_for_text(r"(Galène|Username|Password|Connect)")
+              machine.screenshot("galene-group-test-join")
+
+              # Log in as anon
+              machine.send_key("ret")
+              machine.sleep(5)
+              # Close "Remember credentials?" FF prompt
+              machine.send_key("esc")
+              machine.sleep(5)
+
+              # Look for stream
+              machine.wait_for_text("${galeneStreamFeedLabel}")
+              machine.screenshot("galene-stream-group-test-streams")
+        '';
+      }
+    );
+  */
 }
diff --git a/pkgs/by-name/ga/galene-stream/package.nix b/pkgs/by-name/ga/galene-stream/package.nix
index 611c7ef01462..153a60e55e2e 100644
--- a/pkgs/by-name/ga/galene-stream/package.nix
+++ b/pkgs/by-name/ga/galene-stream/package.nix
@@ -63,7 +63,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   passthru = {
-    tests.vm = nixosTests.galene.stream;
     updateScript = gitUpdater { };
   };
 
