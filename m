From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktailctl: 0.22.3 -> 0.22.4, add update script
Date: Mon, 09 Nov 2026 14:02:21 +0000
Message-ID: <585484.patch.f2c7da8f8136@nixpkgs.nixlore.dev>
In-Reply-To: <585484@nixpkgs.nixlore.dev>
References: <585484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585484/commits/f2c7da8f8136355ef4118b7feab8ca5d61dafffc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/f-koehler/KTailctl/releases/tag/v0.22.4
---
 pkgs/by-name/kt/ktailctl/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/kt/ktailctl/package.nix b/pkgs/by-name/kt/ktailctl/package.nix
index ad3335192dcf..aa88c8d1218b 100644
--- a/pkgs/by-name/kt/ktailctl/package.nix
+++ b/pkgs/by-name/kt/ktailctl/package.nix
@@ -5,6 +5,7 @@
   git,
   go_1_27,
   lib,
+  nix-update-script,
   nlohmann_json,
   stdenv,
   kdePackages,
@@ -12,29 +13,29 @@
 }:
 
 let
-  version = "0.22.3";
+  version = "0.22.4";
 
   src = fetchFromGitHub {
     owner = "f-koehler";
     repo = "KTailctl";
     tag = "v${version}";
-    hash = "sha256-HroxzuXBws4Hr5Q0381gf56alm+g50xJiLGcAsO8inY=";
+    hash = "sha256-MZlzzMy1unm3xWtkJhMBy3rE7g1dAUEBPk4CA/VpchM=";
   };
 
-  goDeps =
+  goModules =
     (buildGo127Module {
       pname = "ktailctl-go-wrapper";
       inherit src version;
       modRoot = "src/tailscale/wrapper";
-      vendorHash = "sha256-QaKaYdPuKxb75lFpnR5RqzrgJaWSCmiFUnKDz64TsaI=";
+      vendorHash = "sha256-MnaVaQ2rJDH2EwiuAJms+KdMde4T/js2Q8ktvDNYExg=";
     }).goModules;
 in
 stdenv.mkDerivation {
   pname = "ktailctl";
-  inherit version src;
+  inherit version src goModules;
 
   postPatch = ''
-    cp -r --reflink=auto ${goDeps} src/tailscale/wrapper/vendor
+    cp -r --reflink=auto ${goModules} src/tailscale/wrapper/vendor
   '';
 
   cmakeFlags = [
@@ -69,6 +70,8 @@ stdenv.mkDerivation {
     qtwayland
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GUI to monitor and manage Tailscale on your Linux desktop";
     changelog = "https://github.com/f-koehler/KTailctl/releases/tag/${src.tag}";
