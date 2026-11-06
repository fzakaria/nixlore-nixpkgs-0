From: "OliMoli" <olimoli@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opentabletdriver: enable uinput
Date: Fri, 06 Nov 2026 14:58:53 +0000
Message-ID: <584043.patch.c58a297c6204@nixpkgs.nixlore.dev>
In-Reply-To: <584043@nixpkgs.nixlore.dev>
References: <584043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584043/commits/c58a297c6204c9d7f695d2e5b0f880ae42d8f2bc
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/opentabletdriver.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/hardware/opentabletdriver.nix b/nixos/modules/hardware/opentabletdriver.nix
index 44e28b31b387..1c362245267a 100644
--- a/nixos/modules/hardware/opentabletdriver.nix
+++ b/nixos/modules/hardware/opentabletdriver.nix
@@ -50,6 +50,8 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    hardware.uinput.enable = true;
+
     environment.systemPackages = [ cfg.package ];
 
     services.udev.packages = [ cfg.package ];
