From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] nixos/tests/boot-stage1: Explicitly disable systemd stage 1
Date: Fri, 22 Aug 2025 05:45:20 +0000
Message-ID: <435781.patch.a261a22e18f6@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/a261a22e18f6d98c46a7e6135f0c20ae3f915022
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/boot-stage1.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/boot-stage1.nix b/nixos/tests/boot-stage1.nix
index e76af3e1dc6f..2fda8355086a 100644
--- a/nixos/tests/boot-stage1.nix
+++ b/nixos/tests/boot-stage1.nix
@@ -1,3 +1,6 @@
+# Remove in 26.11. This test guards against problems with
+# stage-1-init.sh, which will be removed with scripted stage 1.
+
 { pkgs, ... }:
 {
   name = "boot-stage1";
@@ -10,6 +13,8 @@
       ...
     }:
     {
+      boot.initrd.systemd.enable = false;
+
       boot.extraModulePackages =
         let
           compileKernelModule =
