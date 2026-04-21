From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libfrida-core: add nix-update-script passthru
Date: Tue, 21 Apr 2026 09:41:52 +0000
Message-ID: <512039.patch.c257dde7648f@nixpkgs.nixlore.dev>
In-Reply-To: <512039@nixpkgs.nixlore.dev>
References: <512039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512039/commits/c257dde7648f18e1df48dd141d0342e8bcc1870a
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfrida-core/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libfrida-core/package.nix b/pkgs/by-name/li/libfrida-core/package.nix
index bcd5f88d3da4..abf055e1f76c 100644
--- a/pkgs/by-name/li/libfrida-core/package.nix
+++ b/pkgs/by-name/li/libfrida-core/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  nix-update-script,
 }:
 let
   inherit (stdenvNoCC.hostPlatform) system;
@@ -37,6 +38,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Frida core library intended for static linking into bindings";
     homepage = "https://frida.re/";
