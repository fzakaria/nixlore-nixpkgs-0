From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umple: use headless jre
Date: Sat, 04 Jul 2026 15:28:51 +0000
Message-ID: <538410.patch.28676cd0973d@nixpkgs.nixlore.dev>
In-Reply-To: <538410@nixpkgs.nixlore.dev>
References: <538410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538410/commits/28676cd0973d803ea9ad7fd9b954e233aedceb8f
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Umple doesn't use any graphical libraries, so wrapping it with the
headless JRE makes more sense and reduces closure size.
---
 pkgs/by-name/um/umple/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umple/package.nix b/pkgs/by-name/um/umple/package.nix
index d3234708baa2..fcd3d706f3e1 100644
--- a/pkgs/by-name/um/umple/package.nix
+++ b/pkgs/by-name/um/umple/package.nix
@@ -8,7 +8,7 @@
   installShellFiles,
   makeBinaryWrapper,
   opentxl,
-  jre,
+  jre_headless,
 }:
 let
   versions = lib.importJSON ./versions.json;
@@ -112,7 +112,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     done
     # Create wrappers
     for file in *.jar; do
-      makeWrapper ${lib.getExe jre} "$out/bin/''${file%.jar}" \
+      makeWrapper ${lib.getExe jre_headless} "$out/bin/''${file%.jar}" \
         --add-flags "-jar $out/share/java/$file"
     done
     popd
