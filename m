From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] imake: fix for structuredAttrs
Date: Sun, 14 Dec 2025 13:56:04 +0000
Message-ID: <470742.patch.32abdaea3ef5@nixpkgs.nixlore.dev>
In-Reply-To: <470742@nixpkgs.nixlore.dev>
References: <470742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470742/commits/32abdaea3ef594dc9afa3c36b5e5e13a384912f1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tradcpp must be in env for substitution in setupHook
---
 pkgs/by-name/im/imake/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/imake/package.nix b/pkgs/by-name/im/imake/package.nix
index 1c9aaf45ee93..ded538891614 100644
--- a/pkgs/by-name/im/imake/package.nix
+++ b/pkgs/by-name/im/imake/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     CFLAGS = "-DIMAKE_COMPILETIME_CPP='\"${
       if stdenv.hostPlatform.isDarwin then "${tradcpp}/bin/cpp" else "gcc"
     }\"'";
+    inherit tradcpp;
   };
 
   preInstall = ''
@@ -71,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${xorg-cf-files}/lib/X11/config/* $out/lib/X11/config
   '';
 
-  inherit tradcpp xorg-cf-files;
+  inherit xorg-cf-files;
   setupHook = ./setup-hook.sh;
 
   passthru = {
