From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] cups-idprt-sp900: add update script
Date: Fri, 30 Oct 2026 19:07:40 +0000
Message-ID: <581082.patch.e9547b378b7c@nixpkgs.nixlore.dev>
In-Reply-To: <581082@nixpkgs.nixlore.dev>
References: <581082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581082/commits/e9547b378b7c9684533bce8df2f1af8fd6b9aa8b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/cu/cups-idprt-sp900/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cu/cups-idprt-sp900/package.nix b/pkgs/by-name/cu/cups-idprt-sp900/package.nix
index 3a8f8944ad21..b2d7f334b368 100644
--- a/pkgs/by-name/cu/cups-idprt-sp900/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-sp900/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   autoPatchelfHook,
   cups,
+  cups-idprt-update-script,
   e2fsprogs,
   krb5,
   libxcrypt-legacy,
@@ -47,6 +48,11 @@ stdenvNoCC.mkDerivation {
       runHook postInstall
     '';
 
+  passthru.updateScript = [
+    (lib.getExe cups-idprt-update-script)
+    "SP900"
+  ];
+
   meta = {
     description = "CUPS driver for the iDPRT SP900";
     platforms = [
