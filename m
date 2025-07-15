From: "geodic" <th3geodic@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tabby-terminal: use unstable version with electron 36
Date: Tue, 15 Jul 2025 01:02:02 +0000
Message-ID: <425256.patch.08e1088cd384@nixpkgs.nixlore.dev>
In-Reply-To: <425256@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256/commits/08e1088cd384e0257daf77da667ec7c7a6cc309f
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabby-terminal/package.nix    | 19 ++++++++++---------
 .../by-name/ta/tabby-terminal/pkg-hashes.json |  4 ++--
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
index 7a278f229dab..f9e2cad06604 100644
--- a/pkgs/by-name/ta/tabby-terminal/package.nix
+++ b/pkgs/by-name/ta/tabby-terminal/package.nix
@@ -8,7 +8,7 @@
   yarn,
   git,
   patch-package,
-  electron_32,
+  electron_36,
   prefetch-yarn-deps,
   fixup-yarn-lock,
   python3,
@@ -25,13 +25,14 @@
 }:
 
 let
-  version = "1.0.223" ;
+  version = "1.0.233";
+  fullVersion = "1.0.223-unstable-2025-05-24" ;
   
   src = fetchFromGitHub {
     owner = "Eugeny";
     repo = "tabby";
-    rev = "v${version}";
-    hash = "sha256-YWqbVrxG3/tOw1ERkoEosVlz6k2eTkcsQnHAtdKpkpE=";
+    rev = "406e9e1";
+    hash = "sha256-IMrRak6u7LRcvp2Ve2AOreNDPJM0kofMp53sKaobqO4=";
     leaveDotGit = true;
   };
 
@@ -79,7 +80,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tabby-terminal";
-  version = version;
+  version = fullVersion;
   src = src;
 
   patches = [ ./splice-argv.patch ];
@@ -110,16 +111,16 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  electronPackage = electron_32;
+  electronPackage = electron_36;
 
   electronHeaders = fetchurl {
     url = "https://www.electronjs.org/headers/v${finalAttrs.electronPackage.version}/node-v${finalAttrs.electronPackage.version}-headers.tar.gz";
-    hash = "sha256-D9j1wSDzartWUfDm2UrZDrgum2X+vV+DpDlKPFCtBbA=";
+    hash = "sha256-ppac1cHhnxNZTG1RLfBowMMs5qOnzX2KuNgBTVsE/N8=";
   };
 
   electronHeadersSHA = fetchurl {
     url = "https://www.electronjs.org/headers/v${finalAttrs.electronPackage.version}/SHASUMS256.txt";
-    hash = "sha256-ZnWVCzTwwog4kgeFAZGsM2F2mmebrpXMVMxn/K+LWlU=";
+    hash = "sha256-PdAXN3i/CngtTzdgCLP5749mXTfRNj9dporJvrhvvJU=";
   };
 
   buildInputs = [
@@ -177,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
     + ''
       cd $buildDir/node_modules
     ''
-    # Loop thought the "built in" plugins and link them to the node_modules
+    # Loop through the "built in" plugins and link them to the node_modules
     + lib.concatMapStringsSep "\n" (plugin: ''
       ln -fs ../${plugin} ${plugin}
     '') builtinPlugins
diff --git a/pkgs/by-name/ta/tabby-terminal/pkg-hashes.json b/pkgs/by-name/ta/tabby-terminal/pkg-hashes.json
index df16335d72ec..76824a6b7755 100644
--- a/pkgs/by-name/ta/tabby-terminal/pkg-hashes.json
+++ b/pkgs/by-name/ta/tabby-terminal/pkg-hashes.json
@@ -1,6 +1,6 @@
 {
-  ".": "sha256-w0vdE7PSvN8EhkuB0zc9v03clLbo13XFcJ+T9Nl1GHs=",
-  "app": "sha256-34OVqPdlG+sk1Rt8T9pEAgBXTP9LtwghrqeP/zMqRls=",
+  ".": "sha256-yddGJtt82EwdFZU3dXWHB+NJk7aIgaUouNM1ctqwUXs=",
+  "app": "sha256-/4JoOaSFjfHG2BBFKrLjCKDUDa74VSsIEfxCkC36m+E=",
   "web": "sha256-kdER/yB8O7gfWnLZ/rNl4ha1eNnypcVmS1L7RrFCn0Q=",
   "tabby-core": "sha256-Z42TZeE0z96ZRtIFIgGbQyv8gtGY/Llya/Dhs8JtuWo=",
   "tabby-local": "sha256-GmVoeKxF8Sj55fDPN4GhwGVXoktdiwF3EFYTJHGO/NQ=",
