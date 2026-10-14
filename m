From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/vscodium: Fix saving files on x11
Date: Wed, 14 Oct 2026 13:55:51 +0000
Message-ID: <574015.patch.aa4f689b5794@nixpkgs.nixlore.dev>
In-Reply-To: <574015@nixpkgs.nixlore.dev>
References: <574015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574015/commits/aa4f689b5794821d280d8a5924d285666b7d8192
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason `ret` no longer works.
---
 nixos/tests/vscodium.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index 747dd4f70b82..97d7fd57a4aa 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -13,6 +13,8 @@ let
         environment.variables.DISPLAY = "do not use";
 
         fonts.packages = with pkgs; [ dejavu_fonts ];
+
+        programs.ydotool.enable = true;
       };
     xorg =
       { lib, pkgs, ... }:
@@ -28,6 +30,8 @@ let
           ${lib.getExe pkgs.vscodium} --force-device-scale-factor=2
         '';
         test-support.displayManager.auto.user = "alice";
+
+        programs.ydotool.enable = true;
       };
   };
 
@@ -84,7 +88,8 @@ let
               machine.send_key('ctrl-s')
               machine.wait_for_text('(Save|Desktop|alice|Size)')
               machine.screenshot('save_window')
-              machine.send_key('ret')
+              machine.succeed('ydotool mousemove -a 490 380')
+              machine.succeed('ydotool click 0xC0')
 
               # (the default filename is the first line of the file)
               machine.wait_for_file(f'/home/alice/{test_string}')
