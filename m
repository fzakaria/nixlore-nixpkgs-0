From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] displaylink: Update displaylink configuration to use active linuxPackages
Date: Wed, 04 Nov 2026 18:07:08 +0000
Message-ID: <583264.patch.2b486208a031@nixpkgs.nixlore.dev>
In-Reply-To: <583264@nixpkgs.nixlore.dev>
References: <583264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583264/commits/2b486208a031c928d1c35da4251639f42e9e52ce
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced 'inherit evdi;' with 'linuxPackages = config.boot.kernelPackages;' to use the active kernel packages.
---
 nixos/modules/hardware/video/displaylink.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
index 6d7f12e1fd27..edac07f8a22a 100644
--- a/nixos/modules/hardware/video/displaylink.nix
+++ b/nixos/modules/hardware/video/displaylink.nix
@@ -10,8 +10,9 @@ let
 
   evdi = config.boot.kernelPackages.evdi;
 
+  # FIX: Replace inherit evdi; with the active linuxPackages set
   displaylink = pkgs.displaylink.override {
-    inherit evdi;
+    linuxPackages = config.boot.kernelPackages;
   };
 
 in
