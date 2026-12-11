From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] linuxConsoleTools: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:39 +0000
Message-ID: <600690.patch.704f67653b6c@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/704f67653b6c40bfde3b24e817564790bb3ee630
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linuxConsoleTools/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/linuxConsoleTools/package.nix b/pkgs/by-name/li/linuxConsoleTools/package.nix
index 4a88262a699a..8598394a791e 100644
--- a/pkgs/by-name/li/linuxConsoleTools/package.nix
+++ b/pkgs/by-name/li/linuxConsoleTools/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
+  gawk,
   pkg-config,
   SDL2,
   udevCheckHook,
@@ -16,12 +18,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-TaKXRceCt9sY9fN8Sed78WMSHdN2Hi/HY2+gy/NcJFY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     udevCheckHook
   ];
   buildInputs = [
     SDL2
+    bashNonInteractive # Shebangs of jscal-store, jscal-restore and js-set-enum-leds
+    gawk # Shebangs of share/joystick scripts
   ];
 
   makeFlags = [ "DESTDIR=$(out)" ];
