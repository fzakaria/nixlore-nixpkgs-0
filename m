From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] woeusb: use versionCheckHook
Date: Sun, 23 Nov 2025 10:36:38 +0000
Message-ID: <464221.patch.85afc349d614@nixpkgs.nixlore.dev>
In-Reply-To: <464221@nixpkgs.nixlore.dev>
References: <464221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464221/commits/85afc349d6140cdfc81d822e0374a796c9d1d6bd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woeusb/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wo/woeusb/package.nix b/pkgs/by-name/wo/woeusb/package.nix
index 8382ad157ec9..1363487cf310 100644
--- a/pkgs/by-name/wo/woeusb/package.nix
+++ b/pkgs/by-name/wo/woeusb/package.nix
@@ -17,6 +17,7 @@
   util-linux,
   wimlib,
   wget,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -72,14 +73,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
   doInstallCheck = true;
 
-  postInstallCheck = ''
-    # woeusb --version checks for missing runtime dependencies.
-    out_version="$("$out/bin/woeusb" --version)"
-    [ "$out_version" = '${version}' ]
-  '';
-
   meta = with lib; {
     description = "Create bootable USB disks from Windows ISO images";
     homepage = "https://github.com/WoeUSB/WoeUSB";
