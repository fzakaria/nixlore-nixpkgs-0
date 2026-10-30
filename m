From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] cups-idprt-mt888: add update script
Date: Fri, 30 Oct 2026 19:07:38 +0000
Message-ID: <581082.patch.7dcce7a4608e@nixpkgs.nixlore.dev>
In-Reply-To: <581082@nixpkgs.nixlore.dev>
References: <581082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581082/commits/7dcce7a4608eaa1481fc59b9d082c97aad43fcab
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/cu/cups-idprt-mt888/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cu/cups-idprt-mt888/package.nix b/pkgs/by-name/cu/cups-idprt-mt888/package.nix
index d44d77c25116..f80933cc189f 100644
--- a/pkgs/by-name/cu/cups-idprt-mt888/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-mt888/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   autoPatchelfHook,
   cups,
+  cups-idprt-update-script,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -39,6 +40,11 @@ stdenvNoCC.mkDerivation {
       runHook postInstall
     '';
 
+  passthru.updateScript = [
+    (lib.getExe cups-idprt-update-script)
+    "MT888"
+  ];
+
   meta = {
     description = "CUPS driver for the iDPRT MT888";
     platforms = [
