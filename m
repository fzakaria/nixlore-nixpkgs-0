From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] nixos/tests/initrd-network: Explicitly disable systemd stage 1
Date: Fri, 22 Aug 2025 05:45:18 +0000
Message-ID: <435781.patch.8cd4240c6c05@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/8cd4240c6c053df53deb5f3a70c5396d022ca3cf
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/initrd-network.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/initrd-network.nix b/nixos/tests/initrd-network.nix
index b84588f1d250..b43e62db0a52 100644
--- a/nixos/tests/initrd-network.nix
+++ b/nixos/tests/initrd-network.nix
@@ -1,3 +1,5 @@
+# Tests networking in scripted stage 1. Remove in 26.11.
+
 { pkgs, lib, ... }:
 {
   name = "initrd-network";
@@ -8,6 +10,7 @@
     { ... }:
     {
       imports = [ ../modules/profiles/minimal.nix ];
+      boot.initrd.systemd.enable = false;
       boot.initrd.network.enable = true;
       boot.initrd.network.postCommands = ''
         ip addr show
