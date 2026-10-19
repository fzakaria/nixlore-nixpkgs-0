From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] nixos/virtualbox: Disable tests
Date: Mon, 19 Oct 2026 04:21:17 +0000
Message-ID: <575840.patch.01c40409d39c@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/01c40409d39c74af57648735db265baa14b444ef
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/512148#issuecomment-4349181402
---
 nixos/tests/virtualbox.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index ad82fb2da7f4..3183d7cabf31 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -77,8 +77,6 @@ let
 
       virtualisation.virtualbox.guest.enable = true;
 
-      boot.initrd.systemd.enable = false;
-
       boot.initrd.kernelModules = [
         "af_packet"
         "vboxsf"
@@ -462,6 +460,7 @@ let
 
       meta = with pkgs.lib.maintainers; {
         maintainers = [ aszlig ];
+        broken = builtins.trace "This test depends on the removed scripted stage 1." true;
       };
     };
 
