From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ibm-plex: use installFonts hook
Date: Thu, 23 Apr 2026 13:34:45 +0000
Message-ID: <512780.patch.68b20088b4cb@nixpkgs.nixlore.dev>
In-Reply-To: <512780@nixpkgs.nixlore.dev>
References: <512780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512780/commits/68b20088b4cbe1cd2bffceb8c8fd38dcebcde824
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibm-plex/package.nix | 29 +++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
index 92c0f3c5355e..55d7a173298c 100644
--- a/pkgs/by-name/ib/ibm-plex/package.nix
+++ b/pkgs/by-name/ib/ibm-plex/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  symlinkJoin,
+  installFonts,
   families ? [ ],
 }:
 let
@@ -18,22 +20,23 @@ stdenvNoCC.mkDerivation {
   pname = "ibm-plex";
   inherit version;
 
-  srcs = map (
-    family:
-    fetchzip {
-      url = "https://github.com/IBM/plex/releases/download/%40ibm%2Fplex-${family}%40${version}/ibm-plex-${family}.zip";
-      hash = availableFamilies.${family};
-    }
-  ) selectedFamilies;
+  src = symlinkJoin {
+    name = "ibm-plex-src";
+    paths = map (
+      family:
+      fetchzip {
+        url = "https://github.com/IBM/plex/releases/download/%40ibm%2Fplex-${family}%40${version}/ibm-plex-${family}.zip";
+        hash = availableFamilies.${family};
+      }
+    ) selectedFamilies;
+    postBuild = ''
+      find "$out" \( -name hinted -or -name unhinted -or -name split \) -exec rm -fr {} +
+    '';
+  };
 
-  dontUnpack = true;
   sourceRoot = ".";
 
-  installPhase = ''
-    runHook preInstall
-    find $srcs -type f -name '*.otf' -exec install -Dm644 {} -t $out/share/fonts/opentype \;
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   passthru.updateScript = ./update.sh;
 
