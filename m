From: "gaving" <gaving@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Wed, 06 May 2026 19:48:36 +0000
Message-ID: <507531.c4391486390@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4391486390
X-GitHub-Login: gaving
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yanislavcore From my (now reverted) commit:-

So `9b8e6819224551756919099c1fce6e347f5a3803`.

```diff
diff --git i/flake.nix w/flake.nix
index 568ed9b..03624c8 100644
--- i/flake.nix
+++ w/flake.nix
@@ -8,6 +8,7 @@
     impermanence.url = "github:nix-community/impermanence";
     nix-darwin.inputs.nixpkgs.follows = "nixpkgs-darwin";
     nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-25.11";
+    nixpkgs-darwin-fish.url = "github:NixOS/nixpkgs/9b8e6819224551756919099c1fce6e347f5a3803";
     nixos-wsl.inputs.nixpkgs.follows = "nixpkgs";
     nixos-wsl.url = "github:nix-community/NixOS-WSL";
     nixpkgs-darwin.url = "github:NixOS/nixpkgs/nixpkgs-25.11-darwin";
@@ -72,7 +73,6 @@
       ];
     in {
       shade = nix-darwin.lib.darwinSystem {
-        pkgs = nixpkgs.legacyPackages.aarch64-darwin;
         specialArgs = {inherit inputs outputs;};
         modules =
           [
diff --git i/hosts/shade/default.nix w/hosts/shade/default.nix
index 90f673b..2380bba 100644
--- i/hosts/shade/default.nix
+++ w/hosts/shade/default.nix
@@ -24,9 +24,11 @@
   nixpkgs = {
+    hostPlatform = "aarch64-darwin";
     overlays = [
       outputs.overlays.additions
       outputs.overlays.modifications
+      outputs.overlays.pinned-fish
       outputs.overlays.unstable-packages
     ];
     config = {
diff --git i/overlays/default.nix w/overlays/default.nix
index a449920..811e5d0 100644
--- i/overlays/default.nix
+++ w/overlays/default.nix
@@ -20,4 +20,11 @@
       config.allowUnfree = true;
     };
   };
+
+  pinned-fish = final: prev:
+    if prev.stdenv.hostPlatform.isDarwin
+    then {
+      fish = inputs.nixpkgs-darwin-fish.legacyPackages.${prev.stdenv.hostPlatform.system}.fish;
+    }
+    else {};
 }
```
