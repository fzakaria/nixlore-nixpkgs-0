From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hardware.displaylink: add displaylink to xserver.externallyConfiguredDrivers
Date: Thu, 19 Feb 2026 05:24:11 +0000
Message-ID: <491981.patch.71f94c224a0f@nixpkgs.nixlore.dev>
In-Reply-To: <491981@nixpkgs.nixlore.dev>
References: <491981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491981/commits/71f94c224a0f1bf22121b75fe95087174fbc4e28
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add "displaylink" to `services.xserver.externallyConfiguredDrivers`  to
let the xserver module know that said driver has already been configured
out-of-band.

Fixes #491861
---
 nixos/modules/hardware/video/displaylink.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
index d8284e85ae45..bee931da1806 100644
--- a/nixos/modules/hardware/video/displaylink.nix
+++ b/nixos/modules/hardware/video/displaylink.nix
@@ -23,6 +23,8 @@ in
     boot.extraModulePackages = [ evdi ];
     boot.kernelModules = [ "evdi" ];
 
+    services.xserver.externallyConfiguredDrivers = [ "displaylink" ];
+
     environment.etc."X11/xorg.conf.d/40-displaylink.conf".text = ''
       Section "OutputClass"
         Identifier  "DisplayLink"
