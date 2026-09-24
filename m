From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/pcscd: add pcscd plugins to udev packages
Date: Thu, 24 Sep 2026 10:56:16 +0000
Message-ID: <566478.patch.91631c3dd603@nixpkgs.nixlore.dev>
In-Reply-To: <566478@nixpkgs.nixlore.dev>
References: <566478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566478/commits/91631c3dd60369b1d8e996daf185ba099313c03d
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some pcsc plugins, like ccid and pcsc-cyberjack provide udev packages.
---
 nixos/modules/services/hardware/pcscd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 0b9aae8e2bbd..5b977aa3250c 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -109,7 +109,7 @@ in
 
     services.pcscd.plugins = [ pkgs.ccid ];
 
-    services.udev.packages = [ pkgs.ccid ];
+    services.udev.packages = [ pkgs.ccid ] ++ cfg.plugins;
 
     systemd.sockets.pcscd.wantedBy = [ "sockets.target" ];
 
