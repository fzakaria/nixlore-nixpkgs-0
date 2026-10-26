From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.lomiri-system-settings: Fix warnings on sleep calls
Date: Mon, 26 Oct 2026 21:09:34 +0000
Message-ID: <579393.patch.87615401a8c2@nixpkgs.nixlore.dev>
In-Reply-To: <579393@nixpkgs.nixlore.dev>
References: <579393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579393/commits/87615401a8c22d192472492495e419b015d5410e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-system-settings.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/lomiri-system-settings.nix b/nixos/tests/lomiri-system-settings.nix
index d59c3741ff75..a3b9f69b99d9 100644
--- a/nixos/tests/lomiri-system-settings.nix
+++ b/nixos/tests/lomiri-system-settings.nix
@@ -52,11 +52,11 @@
           type = "internal";
           element = "discoverable|None detected";
         }
-        # only text we can really look for with VPN is on a button, OCR on CI struggles with it
         {
           name = "vpn";
           type = "internal";
           element = "Add|Manual|Configuration";
+          # only text we can really look for with VPN is on a button, OCR on CI struggles with it
           skipOCR = true;
         }
 
@@ -116,14 +116,16 @@
       ];
     in
     ''
+      import datetime
+
       machine.wait_for_x()
 
       with subtest("lomiri system settings launches"):
           machine.succeed("lomiri-system-settings >&2 &")
           machine.wait_for_console_text("qml: Plugin about does not exist")
-          machine.sleep(10)
+          machine.sleep(datetime.timedelta(seconds=10))
           machine.send_key("alt-f10")
-          machine.sleep(5)
+          machine.sleep(datetime.timedelta(seconds=5))
           machine.wait_for_text("System Settings")
           machine.screenshot("lss_open")
 
@@ -153,9 +155,9 @@
       with subtest("lomiri system settings localisation works"):
           machine.succeed("env LANG=de_DE.UTF-8 lomiri-system-settings >&2 &")
           machine.wait_for_console_text("qml: Plugin about does not exist")
-          machine.sleep(10)
+          machine.sleep(datetime.timedelta(seconds=10))
           machine.send_key("alt-f10")
-          machine.sleep(5)
+          machine.sleep(datetime.timedelta(seconds=5))
           machine.wait_for_text("Systemeinstellungen")
           machine.screenshot("lss_localised_open")
 
