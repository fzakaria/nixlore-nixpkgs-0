From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/glasgow: add glasgow to systemPackages
Date: Thu, 25 Dec 2025 18:21:40 +0000
Message-ID: <474173.patch.53193bb7294c@nixpkgs.nixlore.dev>
In-Reply-To: <474173@nixpkgs.nixlore.dev>
References: <474173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474173/commits/53193bb7294cf5f5c8f4e0a2fdc2196c8ccb101f
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what various other tools in hardware.* do, it's surpising if
`hardware.glasgow.enable` does not actually give you the `glasgow`
binary in `$PATH`.
---
 nixos/modules/hardware/glasgow.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/glasgow.nix b/nixos/modules/hardware/glasgow.nix
index 9f67937c5f86..8e478e5437d9 100644
--- a/nixos/modules/hardware/glasgow.nix
+++ b/nixos/modules/hardware/glasgow.nix
@@ -22,6 +22,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.glasgow ];
     services.udev.packages = [ pkgs.glasgow ];
     users.groups.plugdev = { };
   };
