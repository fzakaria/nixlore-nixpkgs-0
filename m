From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wsl-vpnkit: use finalAttrs
Date: Thu, 30 Apr 2026 21:51:35 +0000
Message-ID: <515199.patch.e20804d0e9d7@nixpkgs.nixlore.dev>
In-Reply-To: <515199@nixpkgs.nixlore.dev>
References: <515199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515199/commits/e20804d0e9d725f33308833db5f6afdbe6b34de9
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsl-vpnkit/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ws/wsl-vpnkit/package.nix b/pkgs/by-name/ws/wsl-vpnkit/package.nix
index 56daca3b8a13..1af2642f8e78 100644
--- a/pkgs/by-name/ws/wsl-vpnkit/package.nix
+++ b/pkgs/by-name/ws/wsl-vpnkit/package.nix
@@ -17,21 +17,20 @@
 }:
 
 let
-  version = "0.4.1";
   gvproxyWin = gvproxy.overrideAttrs (_: {
     buildPhase = ''
       GOARCH=amd64 GOOS=windows go build -ldflags '-s -w' -o bin/gvproxy-windows.exe ./cmd/gvproxy
     '';
   });
 in
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wsl-vpnkit";
-  inherit version;
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "sakai135";
     repo = "wsl-vpnkit";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Igbr3L2W32s4uBepllSz07bkbI3qwAKMZkBrXLqGrGA=";
   };
 
@@ -70,9 +69,9 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Provides network connectivity to Windows Subsystem for Linux (WSL) when blocked by VPN";
     homepage = "https://github.com/sakai135/wsl-vpnkit";
-    changelog = "https://github.com/sakai135/wsl-vpnkit/releases/tag/v${version}";
+    changelog = "https://github.com/sakai135/wsl-vpnkit/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ terlar ];
     mainProgram = "wsl-vpnkit";
   };
-}
+})
