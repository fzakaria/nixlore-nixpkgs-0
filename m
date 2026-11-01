From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sil: enable structuredAttrs
Date: Sun, 01 Nov 2026 18:14:31 +0000
Message-ID: <581868.patch.7bebbe903593@nixpkgs.nixlore.dev>
In-Reply-To: <581868@nixpkgs.nixlore.dev>
References: <581868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581868/commits/7bebbe9035934540432ac37ffb598dfd0becf227
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sil/package.nix b/pkgs/by-name/si/sil/package.nix
index 8e55947b9cbe..eb6d31d18b2c 100644
--- a/pkgs/by-name/si/sil/package.nix
+++ b/pkgs/by-name/si/sil/package.nix
@@ -51,9 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace config.h --replace "#define FIXED_PATHS" ""
   '';
 
-  preConfigure = ''
-    buildFlagsArray+=("LIBS=-lXaw -lXext -lSM -lICE -lXmu -lXt -lX11 -lncurses")
-  '';
+  buildFlags = [ "LIBS=-lXaw -lXext -lSM -lICE -lXmu -lXt -lX11 -lncurses" ];
 
   # Workaround build failure on -fno-common toolchains like upstream
   # gcc-10. Otherwise build fails as:
@@ -85,6 +83,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Rogue-like game set in the First Age of Middle-earth";
     longDescription = ''
