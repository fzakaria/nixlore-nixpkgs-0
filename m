From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests.lomiri-calculator-app: Use wait_for_window
Date: Sat, 13 Dec 2025 08:08:56 +0000
Message-ID: <470375.patch.ca9dfdbd8170@nixpkgs.nixlore.dev>
In-Reply-To: <470375@nixpkgs.nixlore.dev>
References: <470375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470375/commits/ca9dfdbd817092fe500b598022ef20e83a4b958f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably because IceWM's bar was removed, it can't find the localised window title anymore.

Use wait_for_window to look for the title, since the app doesn't really have OCRable localised elements.
Unfortunate, because wait_for_window can randomly fail to execute and end the test, but what can you do...

(cherry picked from commit 104a2a7738a590c59609e147b55bf49d320091aa)
---
 nixos/tests/lomiri-calculator-app.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-calculator-app.nix b/nixos/tests/lomiri-calculator-app.nix
index 6fde2aaf4e34..cf5719f27e3d 100644
--- a/nixos/tests/lomiri-calculator-app.nix
+++ b/nixos/tests/lomiri-calculator-app.nix
@@ -39,7 +39,7 @@
         machine.sleep(10)
         machine.send_key("alt-f10")
         machine.sleep(5)
-        machine.wait_for_text("Calculator")
+        machine.wait_for_window("Calculator")
         machine.screenshot("lomiri-calculator")
 
     with subtest("lomiri calculator works"):
@@ -63,7 +63,7 @@
         machine.sleep(10)
         machine.send_key("alt-f10")
         machine.sleep(5)
-        machine.wait_for_text("Rechner")
+        machine.wait_for_window("Rechner")
         machine.screenshot("lomiri-calculator_localised")
 
     # History of previous run should have loaded
