From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repath-studio: fix nixos test
Date: Wed, 25 Mar 2026 05:18:24 +0000
Message-ID: <503262.patch.cc1cf1409c4d@nixpkgs.nixlore.dev>
In-Reply-To: <503262@nixpkgs.nixlore.dev>
References: <503262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503262/commits/cc1cf1409c4dbc1c67e79a7c4d789bf33f530935
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a better way to test gui applications using some tool like
`dogtail`. This is not mantainable.

a simple machine.send_key("ret") is not working in icewm file save
dialog

Co-authored-by: Fedi Jamoussi <Fedi.Jamoussi@protonmail.ch>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/repath-studio.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/repath-studio.nix b/nixos/tests/repath-studio.nix
index 15242fdedc88..e6761b94ac58 100644
--- a/nixos/tests/repath-studio.nix
+++ b/nixos/tests/repath-studio.nix
@@ -25,8 +25,13 @@
           repath-studio
         ];
 
-        # electron application, give more memory
+        # electron application, give more memory and cpu
         virtualisation.memorySize = 4096;
+        virtualisation.cores = 4;
+        virtualisation.qemu.options = [
+          # Force qemu at 1020x768 resolution for the Save button click
+          "-vga none -device virtio-gpu-pci,xres=1020,yres=768"
+        ];
       };
   };
 
@@ -52,7 +57,9 @@
     machine.sleep(2)
     machine.send_key("ctrl-shift-s")
     machine.sleep(2)
-    machine.send_chars("/tmp/saved.rps\n")
+    machine.send_chars("/tmp/saved.rps")
+    machine.sleep(2)
+    machine.succeed("su - alice -c 'DISPLAY=:0 xdotool mousemove --sync 975 745 click 1'") # Save file dialog
     machine.sleep(2)
     print(machine.succeed("cat /tmp/saved.rps"))
     assert "${pkgs.repath-studio.version}" in machine.succeed("cat /tmp/saved.rps")
