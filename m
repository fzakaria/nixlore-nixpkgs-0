From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/93] aja-desktop-software: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:50 +0000
Message-ID: <516961.patch.8889bc394f22@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/8889bc394f222199bae469e8685b02a1eecbaf48
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aj/aja-desktop-software/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aj/aja-desktop-software/package.nix b/pkgs/by-name/aj/aja-desktop-software/package.nix
index 2d86fbc194bd..2a14a09dd9d7 100644
--- a/pkgs/by-name/aj/aja-desktop-software/package.nix
+++ b/pkgs/by-name/aj/aja-desktop-software/package.nix
@@ -25,7 +25,7 @@ let
   };
 
   unwrapped = stdenvNoCC.mkDerivation {
-    pname = "${pname}-unwrapped";
+    pname = "aja-desktop-software-unwrapped";
     inherit version;
 
     src = fetchzip {
@@ -108,10 +108,10 @@ buildFHSEnv {
 
   extraInstallCommands = ''
     mkdir -p $out/libexec/aja-desktop
-    mv $out/bin/${pname} $out/libexec/aja-desktop/${pname}
+    mv $out/bin/aja-desktop-software $out/libexec/aja-desktop/aja-desktop-software
 
     for binary in controlpanel controlroom ajanmos systemtest; do
-      makeWrapper "$out/libexec/aja-desktop/${pname}" "$out/bin/aja-$binary" \
+      makeWrapper "$out/libexec/aja-desktop/aja-desktop-software" "$out/bin/aja-$binary" \
         --add-flags "$binary"
     done
   '';
