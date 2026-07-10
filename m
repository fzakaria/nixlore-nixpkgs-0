From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.galene: fix stream feed decoding by specifying h264 level 3.1
Date: Fri, 10 Jul 2026 09:49:43 +0000
Message-ID: <540266.patch.aff72497c09a@nixpkgs.nixlore.dev>
In-Reply-To: <540266@nixpkgs.nixlore.dev>
References: <540266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540266/commits/aff72497c09adfd4033d6e8e8771a0668b7a79bb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Google Gemini/Gemini 3.1 Pro (High)
---
 nixos/tests/galene.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
index 7d3a3eabd422..59d7776c552f 100644
--- a/nixos/tests/galene.nix
+++ b/nixos/tests/galene.nix
@@ -302,7 +302,10 @@ in
                 + "-re -loop 1 -i /etc/${galeneStreamFeedImage} " # loop of feed image
                 + "-map 0:a -map 1:v " # arrange the output stream to have silent audio & looped video
                 + "-c:a mp2 " # stream audio codec
-                + "-c:v libx264 -pix_fmt yuv420p " # stream video codec
+                # note: Force baseline profile and level 3.1 because the GStreamer openh264dec
+                # plugin in galene-stream rejects higher profiles, and 800x600 resolution exceeds
+                # the macroblock limit for level 3.0, causing the test to drop all video frames.
+                + "-c:v libx264 -profile:v baseline -level 3.1 -pix_fmt yuv420p " # stream video codec
                 + "-f mpegts " # stream format
                 + "'srt://localhost:${toString galeneStreamSrtPort}' "
                 + ">/dev/null 2>&1 &"
