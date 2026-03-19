From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] nixosTests.lomiri-clock-app: Fix OCR further
Date: Thu, 19 Mar 2026 19:38:43 +0000
Message-ID: <501400.patch.16ffd4ed5183@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400/commits/16ffd4ed5183bc28a7562a065fd5fff54f095af9
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Localised strings still struggle to be found consistently. Issue seems to be that the app has a somewhat small
horizontal max size, leaving more than half of the screen at the same colour as the app's text. Set IceWM's
background colour to #FFFFFF to fix that discrepancy in background colours.
---
 nixos/tests/lomiri-clock-app.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/lomiri-clock-app.nix b/nixos/tests/lomiri-clock-app.nix
index 6b607cfff5f2..07e8db615ebd 100644
--- a/nixos/tests/lomiri-clock-app.nix
+++ b/nixos/tests/lomiri-clock-app.nix
@@ -18,6 +18,12 @@
         variables = {
           UITK_ICON_THEME = "suru";
         };
+
+        # App has a somewhat small horizontal max size and a white background, while we configure IceWM to have a black background.
+        # Makes OCR less reliable, often completely fails to find the localised text. Force background to be white instead.
+        etc."icewm/prefoverride".text = ''
+          DesktopBackgroundColor=#FFFFFF
+        '';
       };
 
       i18n.supportedLocales = [ "all" ];
