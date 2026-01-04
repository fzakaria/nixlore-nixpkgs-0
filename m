From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] openstack-image: use pkgs.stdenv.hostPlatform.system instead of deprecated pkgs.system
Date: Sun, 04 Jan 2026 16:47:50 +0000
Message-ID: <476897.patch.7e454277c3bd@nixpkgs.nixlore.dev>
In-Reply-To: <476897@nixpkgs.nixlore.dev>
References: <476897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476897/commits/7e454277c3bdd1fd1c4daa09887a0e09b6d299ae
X-GitHub-Login: jrddunbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.system is a deprecated alias that doesn't exist when
allowAliases = false, causing evaluation failures in nixpkgs-review.
---
 nixos/maintainers/scripts/openstack/openstack-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/maintainers/scripts/openstack/openstack-image.nix b/nixos/maintainers/scripts/openstack/openstack-image.nix
index 65ce2fec2033..66837396bb90 100644
--- a/nixos/maintainers/scripts/openstack/openstack-image.nix
+++ b/nixos/maintainers/scripts/openstack/openstack-image.nix
@@ -31,7 +31,7 @@ in
       ;
     inherit (config.image) baseName;
     additionalSpace = "1024M";
-    pkgs = import ../../../.. { inherit (pkgs) system; }; # ensure we use the regular qemu-kvm package
+    pkgs = import ../../../.. { inherit (pkgs.stdenv.hostPlatform) system; }; # ensure we use the regular qemu-kvm package
     configFile = pkgs.writeText "configuration.nix" ''
       {
         imports = [ <nixpkgs/nixos/modules/virtualisation/openstack-config.nix> ];
