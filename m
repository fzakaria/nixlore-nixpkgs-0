From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixosTests.drawterm.wayland: enable on aarch64-linux
Date: Sat, 07 Mar 2026 04:52:15 +0000
Message-ID: <497449.patch.3ba22b632b84@nixpkgs.nixlore.dev>
In-Reply-To: <497449@nixpkgs.nixlore.dev>
References: <497449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497449/commits/3ba22b632b843211181af6625c423d7606bd28ee
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work now that wayland-cage now uses virtio-gpu-pci.
---
 nixos/tests/drawterm.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/drawterm.nix b/nixos/tests/drawterm.nix
index da4ba293990b..ea9d34005c84 100644
--- a/nixos/tests/drawterm.nix
+++ b/nixos/tests/drawterm.nix
@@ -27,7 +27,10 @@ let
           imports = [ ./common/wayland-cage.nix ];
           services.cage.program = "${pkgs.drawterm-wayland}/bin/drawterm";
         };
-      systems = [ "x86_64-linux" ];
+      systems = [
+        "x86_64-linux"
+        "aarch64-linux"
+      ];
     };
   };
 
