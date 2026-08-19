From: "Oleg Malafei" <oleg.malafei@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/ec2: quote values in udev rules
Date: Wed, 19 Aug 2026 18:29:06 +0000
Message-ID: <554398.patch.6d70a14f71e1@nixpkgs.nixlore.dev>
In-Reply-To: <554398@nixpkgs.nixlore.dev>
References: <554398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554398/commits/6d70a14f71e139c8e279d678279aa3b8168df9f6
X-GitHub-Login: olegsnc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udevadm verify (run since the initrd-udev-rules check was added) rejects
unquoted key/value pairs, failing the image build:

  99-local.rules:1 Invalid key/value pair, ignoring.

Older udev silently ignored these rules, which also means the
vda -> xvda symlink hack never actually applied. Quote the values so
the rules both pass verification and take effect.
---
 nixos/tests/ec2.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 1a84033ffed5..d2b84fef7c49 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -20,12 +20,12 @@ let
         {
           # Hack to make the partition resizing work in QEMU.
           boot.initrd.services.udev.rules = ''
-            KERNEL==vda, SYMLINK+=xvda
-            KERNEL==vda1, SYMLINK+=xvda1
+            KERNEL=="vda", SYMLINK+="xvda"
+            KERNEL=="vda1", SYMLINK+="xvda1"
           '';
           services.udev.extraRules = ''
-            KERNEL==vda, SYMLINK+=xvda
-            KERNEL==vda1, SYMLINK+=xvda1
+            KERNEL=="vda", SYMLINK+="xvda"
+            KERNEL=="vda1", SYMLINK+="xvda1"
           '';
 
           amazonImage.format = "qcow2";
