From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/perlless: remove redundant default
Date: Wed, 01 Jul 2026 10:27:07 +0000
Message-ID: <537353.patch.7a093e07deb4@nixpkgs.nixlore.dev>
In-Reply-To: <537353@nixpkgs.nixlore.dev>
References: <537353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537353/commits/7a093e07deb484da93941cea3f7a15932defcb83
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting in 26.05 `boot.initrd.systemd.enable = true` by default, so
there is no need to set it in this profile. See #435781.
---
 nixos/modules/profiles/perlless.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index 0c76742abab1..387a64723043 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -2,7 +2,6 @@
 
 {
   # Remove perl from activation
-  boot.initrd.systemd.enable = lib.mkDefault true;
   system.etc.overlay.enable = lib.mkDefault true;
   services.userborn.enable = lib.mkDefault true;
 
