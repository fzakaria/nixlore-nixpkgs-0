From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: add pam-lastlog to passthru.tests
Date: Mon, 02 Mar 2026 08:50:09 +0000
Message-ID: <495751.patch.c9d208b12e0c@nixpkgs.nixlore.dev>
In-Reply-To: <495751@nixpkgs.nixlore.dev>
References: <495751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495751/commits/c9d208b12e0cd1eb3ebdd6f5eb770a62ba7f68b1
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see in
https://hydra.nixos.org/job/nixos/unstable/nixos.tests.pam-lastlog.x86_64-linux
the pam-lastlog tests caught the issue reported in
https://github.com/NixOS/nixpkgs/issues/493934
If we had added pam-lastlog to passthru.tests then we would've found out
before merging 259.

Hence lets add it
---
 pkgs/os-specific/linux/systemd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 77d8b4666219..9c71a981f065 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -942,6 +942,7 @@ stdenv.mkDerivation (finalAttrs: {
             systemd-misc
             systemd-userdbd
             systemd-homed
+            pam-lastlog
             ;
         };
 
