From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/ringboard: poll for gedit to show up on screen
Date: Sun, 16 Nov 2025 08:22:42 +0000
Message-ID: <462163.patch.cc660fbc680f@nixpkgs.nixlore.dev>
In-Reply-To: <462163@nixpkgs.nixlore.dev>
References: <462163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462163/commits/cc660fbc680fdcabbd53817f783dbaa6e6c39c09
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While polling with `pgrep` earlier, there was a slight chance that the
test might start writing before the application had finished
initializing. Waiting for the actual application to show up on screen
should be a better target for avoiding such a race condition.
---
 nixos/tests/ringboard.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/ringboard.nix b/nixos/tests/ringboard.nix
index 9825a46d50d1..b1072d9f3267 100644
--- a/nixos/tests/ringboard.nix
+++ b/nixos/tests/ringboard.nix
@@ -17,12 +17,14 @@
     test-support.displayManager.auto.user = "alice";
 
     services.xserver.displayManager.sessionCommands = ''
-      '${lib.getExe pkgs.gedit}' &
+      '${lib.getExe pkgs.gedit}' my_document &
     '';
 
     services.ringboard.x11.enable = true;
   };
 
+  enableOCR = true;
+
   testScript =
     { nodes, ... }:
     let
@@ -31,7 +33,8 @@
     ''
       @polling_condition
       def gedit_running():
-        machine.succeed("pgrep gedit")
+        "Check that gedit is running and visible to the user"
+        machine.wait_for_text("my_document")
 
       with subtest("Wait for service startup"):
         machine.wait_for_unit("graphical.target")
