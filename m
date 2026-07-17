From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] nixos/tests/firefox: use machine keyboard interface
Date: Fri, 17 Jul 2026 22:48:47 +0000
Message-ID: <543078.patch.d920fcac52fb@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/d920fcac52fb8259f8449cf2d560b6acfb1fd496
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test invokes xdotool directly for two key presses. Use the shared
machine input interface so the test does not depend on its backend.

Assisted-by: Codex gpt-5.6-sol high
---
 nixos/tests/firefox.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 44aa0734ca14..2eee50f3396a 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -12,11 +12,10 @@
   };
 
   nodes.machine =
-    { pkgs, ... }:
+    { ... }:
 
     {
       imports = [ ./common/x11.nix ];
-      environment.systemPackages = [ pkgs.xdotool ];
 
       programs.firefox = {
         enable = true;
@@ -94,10 +93,10 @@
           machine.copy_from_machine("/tmp/record.wav")
 
       with subtest("Close sound test tab"):
-          machine.execute("xdotool key ctrl+w")
+          machine.send_key("ctrl-w")
 
       with subtest("Close default browser prompt"):
-          machine.execute("xdotool key space")
+          machine.send_key("spc")
 
       with subtest("Wait until Firefox draws the developer tool panel"):
           machine.sleep(10)
