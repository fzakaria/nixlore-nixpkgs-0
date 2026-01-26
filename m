From: "hideyosh1" <penelope.zhong@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] winetricks: add versionCheckHook
Date: Mon, 26 Jan 2026 21:33:22 +0000
Message-ID: <484159.patch.cfcd72b91e43@nixpkgs.nixlore.dev>
In-Reply-To: <484159@nixpkgs.nixlore.dev>
References: <484159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484159/commits/cfcd72b91e43d6012cafa6d161a8bb3a75030dd7
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also add postInstall to replace PATH hacks
---
 .../emulators/wine/winetricks.nix             | 24 ++++---------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
index 609aadfb0fc5..76a3eef7a497 100644
--- a/pkgs/applications/emulators/wine/winetricks.nix
+++ b/pkgs/applications/emulators/wine/winetricks.nix
@@ -11,13 +11,13 @@
   gnugrep,
   gnused,
   gnutar,
-  unrar-free,
   gzip,
   p7zip,
   perl,
   unzip,
   which,
   zenity,
+  unrar-free,
   versionCheckHook,
 }:
 
@@ -33,29 +33,13 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
-  # coreutils is for sha1sum
-  pathAdd = lib.makeBinPath [
-    perl
-    which
-    coreutils
-    zenity
-    curl
-    cabextract
-    unzip
-    p7zip
-    gnused
-    gnugrep
-    bash
-    gawk
-    gnutar
-    gzip
-    unrar-free
-  ];
-
   makeFlags = [ "PREFIX=$(out)" ];
 
   doCheck = false; # requires "bashate"
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   postPatch = ''
     patchShebangs src/winetricks
     substituteInPlace src/winetricks \
