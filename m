From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] nixos/top-level: initrd.systemd.enable -> initrd.enable
Date: Mon, 19 Oct 2026 04:22:07 +0000
Message-ID: <575840.patch.672592656420@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/6725926564204c5230a935cca1c5b3f6f53a8bdd
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index d13cde4eb098..99a5645b8ee6 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -12,7 +12,7 @@ let
     mkdir $out
 
     ${
-      if config.boot.initrd.enable && config.boot.initrd.systemd.enable then
+      if config.boot.initrd.enable then
         ''
           # This must not be a symlink or the abs_path of the grub builder for the tests
           # will resolve the symlink and we end up with a path that doesn't point to a
