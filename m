From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] dotnet-sdk_{10,11}: provide $out/bin/dnx
Date: Sat, 28 Mar 2026 23:39:23 +0000
Message-ID: <504538.patch.f2f375833c5d@nixpkgs.nixlore.dev>
In-Reply-To: <504538@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538/commits/f2f375833c5dccefbbe5412180da75d4d48450de
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #477657
---
 .../development/compilers/dotnet/binary/build-dotnet.nix | 5 +++++
 pkgs/development/compilers/dotnet/combine-packages.nix   | 9 ++++++---
 pkgs/development/compilers/dotnet/source/packages.nix    | 5 +++++
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/binary/build-dotnet.nix b/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
index 3f023ff70757..b6c9165ae996 100644
--- a/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
@@ -159,6 +159,11 @@ mkWrapper type (
 
       mkdir -p $out/bin
       ln -s $out/share/dotnet/dotnet $out/bin/dotnet
+    ''
+    + lib.optionalString (type == "sdk" && lib.versionAtLeast version "10") ''
+      ln -s "$out"/share/dotnet/dnx "$out"/bin/dnx
+    ''
+    + ''
 
       runHook postInstall
     '';
diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index 1b08615b56e8..ef57378cda57 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -36,11 +36,14 @@ mkWrapper "sdk" (
     ignoreCollisions = true;
     nativeBuildInputs = [ makeWrapper ];
     postBuild = ''
-      mkdir -p "$out"/share/dotnet
-      cp "${cli}"/share/dotnet/dotnet $out/share/dotnet
+      mkdir -p "$out"/bin "$out"/share/dotnet
       cp -R "${cli}"/nix-support "$out"/
-      mkdir "$out"/bin
+      cp "${cli}"/share/dotnet/dotnet $out/share/dotnet
       ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
+      if [[ -e "${cli}"/share/dotnet/dnx ]]; then
+        cp "${cli}"/share/dotnet/dnx $out/share/dotnet
+        ln -s "$out"/share/dotnet/dnx "$out"/bin/dnx
+      fi
     ''
     + lib.optionalString (cli ? man) ''
       ln -s ${cli.man} $man
diff --git a/pkgs/development/compilers/dotnet/source/packages.nix b/pkgs/development/compilers/dotnet/source/packages.nix
index 0b5f653c51ba..bc0cf31d32e5 100644
--- a/pkgs/development/compilers/dotnet/source/packages.nix
+++ b/pkgs/development/compilers/dotnet/source/packages.nix
@@ -148,6 +148,11 @@ let
       chmod +w "$out"/share/dotnet
       mkdir "$out"/bin
       ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
+    ''
+    + lib.optionalString (lib.versionAtLeast sdkVersion "10") ''
+      ln -s "$out"/share/dotnet/dnx "$out"/bin/dnx
+    ''
+    + ''
 
       mkdir -p "$artifacts"
       cp -r "$src"/lib/Private.SourceBuilt.Artifacts.*.${targetRid}/* "$artifacts"/
