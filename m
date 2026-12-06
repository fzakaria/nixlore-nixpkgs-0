From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/yubikey-manager: use udev rules from yubikey-manager
Date: Sun, 06 Dec 2026 21:35:01 +0000
Message-ID: <598472.patch.8f41f6b095c3@nixpkgs.nixlore.dev>
In-Reply-To: <598472@nixpkgs.nixlore.dev>
References: <598472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598472/commits/8f41f6b095c37bcdf4d25275eaad47bcc45ded3c
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/programs/yubikey-manager.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/programs/yubikey-manager.nix b/nixos/modules/programs/yubikey-manager.nix
index 3f38beabf474..8ed44bba05e3 100644
--- a/nixos/modules/programs/yubikey-manager.nix
+++ b/nixos/modules/programs/yubikey-manager.nix
@@ -23,9 +23,7 @@ in
     services = {
       pcscd.enable = true;
 
-      # The udev rules we want aren't included in the yubikey-manager package, but
-      # we can get them from yubikey-personalization.
-      udev.packages = [ pkgs.yubikey-personalization ];
+      udev.packages = [ cfg.package ];
     };
   };
 }
