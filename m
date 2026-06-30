From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: 1.0rc2 -> 1.0rc3
Date: Tue, 30 Jun 2026 10:39:34 +0000
Message-ID: <536792.c4842490345@nixpkgs.nixlore.dev>
In-Reply-To: <536792@nixpkgs.nixlore.dev>
References: <536792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536792#issuecomment-4842490345
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on my personal system via:
```diff
diff --git a/flake.nix b/flake.nix
index dbc96a1..8b25ff9 100644
--- a/flake.nix
+++ b/flake.nix
@@ -29,6 +29,7 @@
     };
 
     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
+    nixpkgs-pr.url = "github:nixos/nixpkgs/refs/pull/536792/merge";
 
     hardware = {
       url = "github:nixos/nixos-hardware";
diff --git a/modules/nixos/rgb.nix b/modules/nixos/rgb.nix
index 35b9a08..c6db12e 100644
--- a/modules/nixos/rgb.nix
+++ b/modules/nixos/rgb.nix
@@ -1,6 +1,7 @@
-{ config, lib, ... }:
+{ inputs, pkgs, config, lib, ... }:
 let
   cfg = config.custom.rgb;
+  prPkgs = inputs.nixpkgs-pr.legacyPackages.${pkgs.system};
 in
 {
   options.custom.rgb = {
@@ -9,6 +10,7 @@ in
 
   config = lib.mkIf cfg.enable {
     services.hardware.openrgb.enable = true;
+    services.hardware.openrgb.package = prPkgs.openrgb;
 
     environment.persistence."/persist".files = [
       # The OpenRGB system service stores its server-side configuration here.
```

It worked correctly to control my devices.
