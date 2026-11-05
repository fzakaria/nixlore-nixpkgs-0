From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.galene: fix stream test
Date: Thu, 05 Nov 2026 08:18:09 +0000
Message-ID: <583513.patch.c06c8374cfef@nixpkgs.nixlore.dev>
In-Reply-To: <583513@nixpkgs.nixlore.dev>
References: <583513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583513/commits/c06c8374cfef584ae89e0b7a924ffad569bc2ab2
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: `DeepSeek V4.1 Flash Free`, which helped me investigate and
fix the issue.
---
 nixos/tests/galene.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
index 7d3a3eabd422..7ebe0278e91d 100644
--- a/nixos/tests/galene.nix
+++ b/nixos/tests/galene.nix
@@ -212,6 +212,15 @@ in
       galeneStreamSrtPort = 9710;
       galeneStreamFeedImage = "galene-stream-feed.png";
       galeneStreamFeedLabel = "Example";
+
+      # Firefox obfuscates ICE host candidates as mDNS .local names.
+      # Galene's Pion server disables mDNS, so it cannot resolve them and the
+      # WebRTC transport never completes (the stream stays black).
+      firefoxWithWebrtc = pkgs.firefox.override {
+        extraPrefs = ''
+          defaultPref("media.peerconnection.ice.obfuscate_host_addresses", false);
+        '';
+      };
     in
     {
       name = "galene-stream-works";
@@ -255,7 +264,7 @@ in
 
             systemPackages = with pkgs; [
               ffmpeg
-              firefox
+              firefoxWithWebrtc
               galene-stream
             ];
           };
@@ -319,6 +328,11 @@ in
             machine.wait_for_text(r"(Galène|Username|Password|Connect)")
             machine.screenshot("galene-group-test-join")
 
+            # Reload the page, else the stream feed label doesn't show up
+            # TODO: figure out why
+            machine.send_key("f5")
+            machine.sleep(5)
+
             # Log in as anon
             machine.send_key("ret")
             machine.sleep(5)
