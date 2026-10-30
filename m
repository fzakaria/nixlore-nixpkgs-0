From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] cups-idprt-tspl: add update script
Date: Fri, 30 Oct 2026 19:07:41 +0000
Message-ID: <581082.patch.1c400f239bd3@nixpkgs.nixlore.dev>
In-Reply-To: <581082@nixpkgs.nixlore.dev>
References: <581082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581082/commits/1c400f239bd3a18ebf221643ccc22807bcd70d7d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/cu/cups-idprt-tspl/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cu/cups-idprt-tspl/package.nix b/pkgs/by-name/cu/cups-idprt-tspl/package.nix
index 9d15187c7132..10c4ed191682 100644
--- a/pkgs/by-name/cu/cups-idprt-tspl/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-tspl/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   autoPatchelfHook,
   cups,
+  cups-idprt-update-script,
   e2fsprogs,
   krb5,
   libxcrypt-legacy,
@@ -48,6 +49,11 @@ stdenvNoCC.mkDerivation {
       runHook postInstall
     '';
 
+  passthru.updateScript = [
+    (lib.getExe cups-idprt-update-script)
+    "SP410"
+  ];
+
   meta = {
     description = "CUPS drivers for TSPL-based iDPRT thermal label printers (SP210, SP310, SP320, SP320E, SP410, SP410BT, SP420, SP450, SP460BT)";
     platforms = [
