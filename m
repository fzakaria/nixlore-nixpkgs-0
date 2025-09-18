From: =?utf-8?q?Sim=C3=A3o_Gomes_Viana?= <simao.gomes@toowoxx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/initrd: overwrite /nixos-closure link in initrd-find-nixos-closure
Date: Thu, 18 Sep 2025 08:41:30 +0000
Message-ID: <443980.patch.e81b3a2e5630@nixpkgs.nixlore.dev>
In-Reply-To: <443980@nixpkgs.nixlore.dev>
References: <443980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443980/commits/e81b3a2e5630980e59f6f07bc2b45d6bfc45fdd2
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case the closure was already symlinked and when the activation service ran before switching root, it would fail, causing the system to not be able to leave the first stage, saying "Switch root target does not contain usable init".

On regular, mutable NixOS systems this is usually not an issue, however, when building read-only images where `/nix/store` is mounted to `/sysroot/nix/store`, edge cases like this are more likely to happen.
---
 nixos/modules/system/boot/systemd/initrd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 3493f5f9a1a5..b6b699ae6db9 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -641,7 +641,7 @@ in
             # Assume the directory containing the init script is the closure.
             closure="$(dirname "$closure")"
 
-            ln --symbolic "$closure" /nixos-closure
+            ln -sf "$closure" /nixos-closure
 
             # If we are not booting a NixOS closure (e.g. init=/bin/sh),
             # we don't know what root to prepare so we don't do anything
