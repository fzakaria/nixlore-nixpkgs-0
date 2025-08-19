From: "cupcakearmy" <hi@nicco.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add auto update
Date: Tue, 19 Aug 2025 21:05:30 +0000
Message-ID: <435098.patch.6425d8cc3c54@nixpkgs.nixlore.dev>
In-Reply-To: <435098@nixpkgs.nixlore.dev>
References: <435098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435098/commits/6425d8cc3c54758ac6366487c33a106a5ab33913
X-GitHub-Login: cupcakearmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/nv/nvs/package.nix b/pkgs/by-name/nv/nvs/package.nix
index a445c397b79c..e73c3a5e2f76 100644
--- a/pkgs/by-name/nv/nvs/package.nix
+++ b/pkgs/by-name/nv/nvs/package.nix
@@ -4,6 +4,7 @@
   installShellFiles,
   writableTmpDirAsHomeHook,
   lib,
+  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "nvs";
@@ -37,6 +38,10 @@ buildGoModule (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     mainProgram = "nvs";
     description = "Lightweight Neovim Version & Config Manager CLI tool to install, switch, list, uninstall, and reset Neovim versions";
