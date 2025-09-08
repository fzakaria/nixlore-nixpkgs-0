From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.libresprite: improve test consistency
Date: Mon, 08 Sep 2025 11:35:56 +0000
Message-ID: <441184.patch.257532081471@nixpkgs.nixlore.dev>
In-Reply-To: <441184@nixpkgs.nixlore.dev>
References: <441184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441184/commits/2575320814712d95bca23a4fff8f33ea1a8fe4af
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The larger font and shorter test word is making the test far more frequently locally and should stop the hour long runs on hydra
---
 nixos/tests/libresprite.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/libresprite.nix b/nixos/tests/libresprite.nix
index 76417b80ee2e..7fb3378e7910 100644
--- a/nixos/tests/libresprite.nix
+++ b/nixos/tests/libresprite.nix
@@ -23,10 +23,10 @@
 
   testScript = ''
     machine.wait_for_x()
-    machine.succeed("convert -font DejaVu-Sans +antialias label:'IT WORKS' image.png")
+    machine.succeed("convert -font DejaVu-Sans -pointsize 48 +antialias label:'WORKS' image.png")
     machine.execute("libresprite image.png >&2 &")
     machine.wait_for_window("LibreSprite ${pkgs.libresprite.version}-dev")
-    machine.wait_for_text("IT WORKS")
+    machine.wait_for_text("WORKS")
     machine.screenshot("screen")
   '';
 }
