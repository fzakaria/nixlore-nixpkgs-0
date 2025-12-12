From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nixosTests.lomiri-camera-app.v4l2-qr: Fix click on QR button
Date: Fri, 12 Dec 2025 22:22:48 +0000
Message-ID: <470269.patch.3583d98c09bf@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/3583d98c09bf0dccc16e7fc0b9f16e0b8be3dec9
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19b2e9cafea0b2e18e04a2c493ead9c92d43fc5d)
---
 nixos/tests/lomiri-camera-app.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-camera-app.nix b/nixos/tests/lomiri-camera-app.nix
index 24824a30cd4b..80b50fb62742 100644
--- a/nixos/tests/lomiri-camera-app.nix
+++ b/nixos/tests/lomiri-camera-app.nix
@@ -244,12 +244,12 @@ in
             machine.send_key("alt-f10")
             machine.sleep(5)
             machine.wait_for_text("${feedLabel}")
-            machine.succeed("xdotool mousemove 510 670 click 1") # open up QR decode result
+            machine.succeed("xdotool mousemove 510 720 click 1") # open up QR decode result
 
             # OCR is struggling to recognise the text. Click the clipboard button, check what got copied
             machine.sleep(5)
             machine.screenshot("lomiri-barcode_decode")
-            machine.succeed("xdotool mousemove 540 590 click 1")
+            machine.succeed("xdotool mousemove 540 640 click 1")
             machine.wait_until_succeeds("env DISPLAY=:0 xclip -selection clipboard -o | grep -q '${feedQrContent}'")
       '';
     }
