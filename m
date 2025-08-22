From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] nixos/tests/initrd-network-ssh: Explicitly disable systemd stage 1
Date: Fri, 22 Aug 2025 05:45:21 +0000
Message-ID: <435781.patch.482da791bfe6@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/482da791bfe649278e988f7414a322d7a43897c9
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/initrd-network-ssh/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/initrd-network-ssh/default.nix b/nixos/tests/initrd-network-ssh/default.nix
index 510a9f7ef4e5..60b888b69a86 100644
--- a/nixos/tests/initrd-network-ssh/default.nix
+++ b/nixos/tests/initrd-network-ssh/default.nix
@@ -1,3 +1,5 @@
+# This tests SSH in scripted stage 1. Remove in 26.11.
+
 import ../make-test-python.nix (
   { lib, pkgs, ... }:
 
@@ -14,6 +16,7 @@ import ../make-test-python.nix (
           boot.kernelParams = [
             "ip=${config.networking.primaryIPAddress}:::255.255.255.0::eth1:none"
           ];
+          boot.initrd.systemd.enable = false;
           boot.initrd.network = {
             enable = true;
             ssh = {
