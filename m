From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetbuildhelpers: add license
Date: Fri, 11 Sep 2026 05:51:27 +0000
Message-ID: <562156.patch.f58689df4aa4@nixpkgs.nixlore.dev>
In-Reply-To: <562156@nixpkgs.nixlore.dev>
References: <562156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562156/commits/f58689df4aa4b47754c859f1061c65ab67ff0fce
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/do/dotnetbuildhelpers/package.nix | 32 +++++++++++--------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/do/dotnetbuildhelpers/package.nix b/pkgs/by-name/do/dotnetbuildhelpers/package.nix
index 8ce5e346be81..f9e12d1edde3 100644
--- a/pkgs/by-name/do/dotnetbuildhelpers/package.nix
+++ b/pkgs/by-name/do/dotnetbuildhelpers/package.nix
@@ -1,19 +1,25 @@
 {
+  lib,
   runCommand,
   mono,
   pkg-config,
 }:
-runCommand "dotnetbuildhelpers" { preferLocalBuild = true; } ''
-  target="$out/bin"
-  mkdir -p "$target"
+runCommand "dotnetbuildhelpers"
+  {
+    preferLocalBuild = true;
+    meta.license = lib.licenses.mit;
+  }
+  ''
+    target="$out/bin"
+    mkdir -p "$target"
 
-  for script in ${./create-pkg-config-for-dll.sh} ${./patch-fsharp-targets.sh} ${./remove-duplicated-dlls.sh} ${./placate-nuget.sh} ${./placate-paket.sh}
-  do
-    scriptName="$(basename "$script" | cut -f 2- -d -)"
-    cp -v "$script" "$target"/"$scriptName"
-    chmod 755 "$target"/"$scriptName"
-    patchShebangs "$target"/"$scriptName"
-    substituteInPlace "$target"/"$scriptName" --replace pkg-config ${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config
-    substituteInPlace "$target"/"$scriptName" --replace monodis ${mono}/bin/monodis
-  done
-''
+    for script in ${./create-pkg-config-for-dll.sh} ${./patch-fsharp-targets.sh} ${./remove-duplicated-dlls.sh} ${./placate-nuget.sh} ${./placate-paket.sh}
+    do
+      scriptName="$(basename "$script" | cut -f 2- -d -)"
+      cp -v "$script" "$target"/"$scriptName"
+      chmod 755 "$target"/"$scriptName"
+      patchShebangs "$target"/"$scriptName"
+      substituteInPlace "$target"/"$scriptName" --replace pkg-config ${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config
+      substituteInPlace "$target"/"$scriptName" --replace monodis ${mono}/bin/monodis
+    done
+  ''
