From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/virtualbox: fix evaluation error
Date: Sat, 28 Nov 2026 18:03:02 +0000
Message-ID: <594659.patch.0ef46068eaf7@nixpkgs.nixlore.dev>
In-Reply-To: <594659@nixpkgs.nixlore.dev>
References: <594659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594659/commits/0ef46068eaf7d7ac57ccd972fcc02eba64eb3b7b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-host.nix | 2 +-
 pkgs/by-name/vi/virtualboxExtpack/package.nix    | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
index 56ba741dc2e4..a88748a1f033 100644
--- a/nixos/modules/virtualisation/virtualbox-host.nix
+++ b/nixos/modules/virtualisation/virtualbox-host.nix
@@ -18,7 +18,7 @@ let
   };
 
   kernelModules = config.boot.kernelPackages.virtualbox.override {
-    inherit virtualbox;
+    virtualboxHardened = virtualbox;
   };
 
 in
diff --git a/pkgs/by-name/vi/virtualboxExtpack/package.nix b/pkgs/by-name/vi/virtualboxExtpack/package.nix
index 7d094d144a2a..783e8e1dd4e7 100644
--- a/pkgs/by-name/vi/virtualboxExtpack/package.nix
+++ b/pkgs/by-name/vi/virtualboxExtpack/package.nix
@@ -1,7 +1,6 @@
 {
   fetchurl,
   lib,
-  virtualbox,
 }:
 fetchurl rec {
   pname = "virtualbox-extpack";
