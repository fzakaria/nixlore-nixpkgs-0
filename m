From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] urserver: add versionCheckHook
Date: Mon, 18 Aug 2025 09:47:44 +0000
Message-ID: <434689.patch.1142f675aa04@nixpkgs.nixlore.dev>
In-Reply-To: <434689@nixpkgs.nixlore.dev>
References: <434689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434689/commits/1142f675aa04dfc1d4f6d5a5262a0df4d935ec8e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urserver/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ur/urserver/package.nix b/pkgs/by-name/ur/urserver/package.nix
index b3f9261060be..98f1ca2e2cf7 100644
--- a/pkgs/by-name/ur/urserver/package.nix
+++ b/pkgs/by-name/ur/urserver/package.nix
@@ -7,6 +7,7 @@
   libX11,
   libXtst,
   makeWrapper,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r manager $out/bin/manager
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://www.unifiedremote.com/";
     description = "One-and-only remote for your computer";
@@ -45,5 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ sfrijters ];
     platforms = [ "x86_64-linux" ];
+    mainProgram = "urserver";
   };
 })
