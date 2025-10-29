From: =?utf-8?q?Luukas_P=C3=B6rtfors?= <lajp@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: remove icewm taskbar
Date: Wed, 29 Oct 2025 15:47:26 +0000
Message-ID: <456757.patch.3dbb5b9eb649@nixpkgs.nixlore.dev>
In-Reply-To: <456757@nixpkgs.nixlore.dev>
References: <456757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456757/commits/3dbb5b9eb6494736886b04ad2a8b9d20415d9dc1
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matias Zwinger <matias@zwinger.fi>
---
 nixos/tests/common/x11.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index 3d4b2fb71105..16bdbfa7ae24 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -15,8 +15,15 @@
   services.displayManager.defaultSession = lib.mkDefault "none+icewm";
   services.xserver.windowManager.icewm.enable = true;
 
-  # Help with OCR
-  environment.etc."icewm/theme".text = ''
-    Theme="gtk2/default.theme"
-  '';
+  environment.etc = {
+    # Help with OCR
+    "icewm/theme".text = ''
+      Theme="gtk2/default.theme"
+    '';
+    # Remove task bar to avoid non-determinism
+    "icewm/preferences".text = ''
+      ShowTaskBar=0
+    '';
+  };
+
 }
