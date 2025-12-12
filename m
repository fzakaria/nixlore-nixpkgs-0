From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixosTests.lomiri-clock-app: Fix OCR
Date: Fri, 12 Dec 2025 23:43:32 +0000
Message-ID: <470287.patch.0115364c74ec@nixpkgs.nixlore.dev>
In-Reply-To: <470287@nixpkgs.nixlore.dev>
References: <470287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470287/commits/0115364c74ecbd177d6ce97d9c9682201ffd5959
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, it can't find the current localised texts anymore.

Add localised names for days of the week. Also add unlocalised one to the English test, for consistency.
---
 nixos/tests/lomiri-clock-app.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-clock-app.nix b/nixos/tests/lomiri-clock-app.nix
index d5cb72394abc..6b607cfff5f2 100644
--- a/nixos/tests/lomiri-clock-app.nix
+++ b/nixos/tests/lomiri-clock-app.nix
@@ -38,7 +38,7 @@
         machine.sleep(10)
         machine.send_key("alt-f10")
         machine.sleep(5)
-        machine.wait_for_text(r"(clock.ubports|City|Alarms)")
+        machine.wait_for_text(r"(clock.ubports|City|Alarms|Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday)")
         machine.screenshot("lomiri-clock_open")
 
     machine.succeed("pkill -f lomiri-clock-app")
@@ -48,7 +48,7 @@
         machine.sleep(10)
         machine.send_key("alt-f10")
         machine.sleep(5)
-        machine.wait_for_text(r"(Stadt|Weckzeiten)")
+        machine.wait_for_text(r"(Stadt|Weckzeiten|Montag|Dienstag|Mittwoch|Donnerstag|Freitag|Samstag|Sonntag)")
         machine.screenshot("lomiri-clock_localised")
   '';
 }
