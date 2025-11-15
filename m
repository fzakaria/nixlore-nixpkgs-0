From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets: add comma, nix-prefetch-github, nixos-option
Date: Sat, 15 Nov 2025 19:47:11 +0000
Message-ID: <462022.patch.be31c4c82b4a@nixpkgs.nixlore.dev>
In-Reply-To: <462022@nixpkgs.nixlore.dev>
References: <462022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462022/commits/be31c4c82b4afa9380e8b83e1463cc4b9a0d29bf
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index dc16f7ab3cd4..501bf971736b 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -22,12 +22,15 @@
   nix-direnv,
   nix-du,
   nix-fast-build,
+  nix-prefetch-github,
   haskell,
   nix-serve-ng,
   nixos-rebuild-ng,
   colmena,
+  comma,
   nix-update,
   nix-init,
+  nixos-option,
   nurl,
 
   storeDir ? "/nix/store",
@@ -141,6 +144,10 @@ let
             inherit (self) nix-eval-jobs;
           };
 
+          nix-prefetch-github = nix-prefetch-github.override {
+            nix = self.lix;
+          };
+
           nix-serve-ng = lib.pipe (nix-serve-ng.override { nix = self.lix; }) [
             (haskell.lib.compose.enableCabalFlag "lix")
             (haskell.lib.compose.overrideCabal (drv: {
@@ -158,6 +165,10 @@ let
             inherit (self) nix-eval-jobs;
           };
 
+          comma = comma.override {
+            nix = self.lix;
+          };
+
           nix-update = nix-update.override {
             nix = self.lix;
             inherit (self) nixpkgs-review;
@@ -171,6 +182,10 @@ let
           nurl = nurl.override {
             nix = self.lix;
           };
+
+          nixos-option = nixos-option.override {
+            nix = self.lix;
+          };
         };
     };
 
