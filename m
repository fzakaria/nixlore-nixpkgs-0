From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixosTests.lomiri-docviewer-app: Fix OCR
Date: Sat, 13 Dec 2025 08:08:53 +0000
Message-ID: <470375.patch.2d442c8b62f5@nixpkgs.nixlore.dev>
In-Reply-To: <470375@nixpkgs.nixlore.dev>
References: <470375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470375/commits/2d442c8b62f5dc95c66257e6d28c3c213386e255
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IceWM bar is gone, mouse cursor is now in the way of the text.

Add some more text to look for.

(cherry picked from commit aa00efe1b89ba6ed08af0d93def17af945269800)
---
 nixos/tests/lomiri-docviewer-app.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-docviewer-app.nix b/nixos/tests/lomiri-docviewer-app.nix
index ad9174e15d30..073ea357f6eb 100644
--- a/nixos/tests/lomiri-docviewer-app.nix
+++ b/nixos/tests/lomiri-docviewer-app.nix
@@ -49,7 +49,7 @@ in
         machine.sleep(10)
         machine.send_key("alt-f10")
         machine.sleep(5)
-        machine.wait_for_text("No documents")
+        machine.wait_for_text(r"(No documents|Connect your device|drag files|removable media)")
         machine.screenshot("lomiri-docviewer_open")
 
     machine.succeed("pkill -f lomiri-docviewer-app")
@@ -93,7 +93,7 @@ in
         machine.sleep(10)
         machine.send_key("alt-f10")
         machine.sleep(5)
-        machine.wait_for_text("Keine Dokumente")
+        machine.wait_for_text(r"(Keine Dokumente|Rechner verbinden|Dokumentenordner ziehen|Dokumenten einstecken)")
         machine.screenshot("lomiri-docviewer_localised")
   '';
 }
