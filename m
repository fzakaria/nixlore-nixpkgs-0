From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] cups-idprt-mt890: add update script
Date: Fri, 30 Oct 2026 19:07:39 +0000
Message-ID: <581082.patch.c9c032de92fb@nixpkgs.nixlore.dev>
In-Reply-To: <581082@nixpkgs.nixlore.dev>
References: <581082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581082/commits/c9c032de92fb63ae0604bbc08bd7727346928f45
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/cu/cups-idprt-mt890/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cu/cups-idprt-mt890/package.nix b/pkgs/by-name/cu/cups-idprt-mt890/package.nix
index 12049ca7e09f..84ac1746692a 100644
--- a/pkgs/by-name/cu/cups-idprt-mt890/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-mt890/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   autoPatchelfHook,
   cups,
+  cups-idprt-update-script,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -40,6 +41,11 @@ stdenvNoCC.mkDerivation {
       runHook postInstall
     '';
 
+  passthru.updateScript = [
+    (lib.getExe cups-idprt-update-script)
+    "MT890"
+  ];
+
   meta = {
     description = "CUPS driver for the iDPRT MT890";
     platforms = [
