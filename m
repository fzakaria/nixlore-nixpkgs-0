From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autosubst2: use justStaticExecutables
Date: Fri, 06 Nov 2026 13:46:39 +0000
Message-ID: <584024.patch.871a0b17214f@nixpkgs.nixlore.dev>
In-Reply-To: <584024@nixpkgs.nixlore.dev>
References: <584024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584024/commits/871a0b17214f3931c4bdfe310d5556eb1d00be91
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dynamic linking kept GHC and all Haskell libraries in the closure.

The closure goes from 3.3 GiB to about 74 MiB.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/au/autosubst2/package.nix | 86 ++++++++++++++------------
 1 file changed, 46 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/au/autosubst2/package.nix b/pkgs/by-name/au/autosubst2/package.nix
index e1fb55fb6824..005f12136b7f 100644
--- a/pkgs/by-name/au/autosubst2/package.nix
+++ b/pkgs/by-name/au/autosubst2/package.nix
@@ -1,49 +1,55 @@
 {
   lib,
+  haskell,
   haskellPackages,
   fetchFromGitHub,
 }:
 
-haskellPackages.mkDerivation {
-  pname = "autosubst2";
-  version = "0-unstable-2022-07-04";
+haskell.lib.compose.justStaticExecutables (
+  haskellPackages.callPackage (
+    { mkDerivation }:
+    mkDerivation {
+      pname = "autosubst2";
+      version = "0-unstable-2022-07-04";
 
-  src = fetchFromGitHub {
-    owner = "uds-psl";
-    repo = "autosubst2";
-    rev = "8a71e1dc4dea81f13a9572ea302064eb374566c6";
-    hash = "sha256-3n87NBi3NbuDb44/oEnzjNk/TAHUwATJYuaw70k/tpk=";
-  };
-  patches = [ ./imports.patch ];
+      src = fetchFromGitHub {
+        owner = "uds-psl";
+        repo = "autosubst2";
+        rev = "8a71e1dc4dea81f13a9572ea302064eb374566c6";
+        hash = "sha256-3n87NBi3NbuDb44/oEnzjNk/TAHUwATJYuaw70k/tpk=";
+      };
+      patches = [ ./imports.patch ];
 
-  isLibrary = true;
-  isExecutable = true;
-  libraryHaskellDepends = with haskellPackages; [
-    base
-    parsec
-    containers
-    mtl
-    array
-    wl-pprint
-    graphviz
-    text
-  ];
-  executableHaskellDepends = with haskellPackages; [
-    base
-    optparse-applicative
-    wl-pprint
-    directory
-  ];
-  testHaskellDepends = with haskellPackages; [
-    base
-    QuickCheck
-    containers
-  ];
-  doCheck = false;
+      isLibrary = true;
+      isExecutable = true;
+      libraryHaskellDepends = with haskellPackages; [
+        base
+        parsec
+        containers
+        mtl
+        array
+        wl-pprint
+        graphviz
+        text
+      ];
+      executableHaskellDepends = with haskellPackages; [
+        base
+        optparse-applicative
+        wl-pprint
+        directory
+      ];
+      testHaskellDepends = with haskellPackages; [
+        base
+        QuickCheck
+        containers
+      ];
+      doCheck = false;
 
-  homepage = "https://github.com/uds-psl/autosubst2";
-  description = "Tool for generating de Bruijn boilerplate Coq code to handle substitutions in languages with binders";
-  maintainers = with lib.maintainers; [ chen ];
-  license = lib.licenses.bsd3;
-  mainProgram = "as2-exe";
-}
+      homepage = "https://github.com/uds-psl/autosubst2";
+      description = "Tool for generating de Bruijn boilerplate Coq code to handle substitutions in languages with binders";
+      maintainers = with lib.maintainers; [ chen ];
+      license = lib.licenses.bsd3;
+      mainProgram = "as2-exe";
+    }
+  ) { }
+)
