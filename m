From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] nixos/tests/luks: Explicitly disable systemd stage 1
Date: Fri, 22 Aug 2025 05:45:22 +0000
Message-ID: <435781.patch.de7ea54d822f@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/de7ea54d822f6af969fff218689f11a085439fe9
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd stage 1 is covered by
`nixos.tests.systemd-initrd-luks-password`, but we should still test
scripted stage 1 for the time being.
---
 nixos/tests/luks.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/luks.nix b/nixos/tests/luks.nix
index 7440d110ad28..db2672eefdc0 100644
--- a/nixos/tests/luks.nix
+++ b/nixos/tests/luks.nix
@@ -1,3 +1,5 @@
+# Tests LUKS specifically with scripted stage 1. Remove in 26.11.
+
 { lib, pkgs, ... }:
 {
   name = "luks";
@@ -6,6 +8,8 @@
     { pkgs, ... }:
     {
 
+      boot.initrd.systemd.enable = false;
+
       # Use systemd-boot
       virtualisation = {
         emptyDiskImages = [
