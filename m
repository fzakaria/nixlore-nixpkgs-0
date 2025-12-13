From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.lomiri: Add None return to functions that return nothing
Date: Sat, 13 Dec 2025 12:38:22 +0000
Message-ID: <470425.patch.e57e93391271@nixpkgs.nixlore.dev>
In-Reply-To: <470425@nixpkgs.nixlore.dev>
References: <470425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470425/commits/e57e933912718804bc9fa2f3dba82341beb5489b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stops the warning message:

> By default the bodies of untyped functions are not checked, consider using --check-untyped-defs  [annotation-unchecked]

(cherry picked from commit f992d9085cef3e2fdd94670ce77b26264bb51b72)
---
 nixos/tests/lomiri.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 7364e6046c67..cb24a77618fe 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -120,7 +120,7 @@ let
             )
       return check_for_color_continued_presence_retry
 
-    def ensure_lomiri_running():
+    def ensure_lomiri_running() -> None:
       """
       Ensure that Lomiri has finished starting up.
       """
@@ -141,7 +141,7 @@ let
 
       machine.screenshot("lomiri_launched")
 
-    def wait_for_text(text):
+    def wait_for_text(text) -> None:
       """
       Wait for on-screen text, and try to optimise retry count for slow hardware.
       """
@@ -149,7 +149,7 @@ let
       machine.sleep(30)
       machine.wait_for_text(text)
 
-    def toggle_maximise():
+    def toggle_maximise() -> None:
       """
       Maximise the current window.
       """
@@ -163,7 +163,7 @@ let
       machine.send_key("esc")
       machine.sleep(5)
 
-    def mouse_click(xpos, ypos):
+    def mouse_click(xpos, ypos) -> None:
       """
       Move the mouse to a screen location and hit left-click.
       """
@@ -176,7 +176,7 @@ let
       machine.execute("ydotool click 0xC0")
       machine.sleep(2)
 
-    def open_starter():
+    def open_starter() -> None:
       """
       Open the starter, and ensure it's opened.
       """
