From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.signond: Add missing build dep
Date: Tue, 03 Nov 2026 14:59:30 +0000
Message-ID: <582710.patch.066d6079a368@nixpkgs.nixlore.dev>
In-Reply-To: <582710@nixpkgs.nixlore.dev>
References: <582710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582710/commits/066d6079a368d31d57bd00632187928e91ef63e7
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-sh: /build/source/lib/plugins/doc/html/inherit_graph_2.dot:1: error: Problems running dot: exit code=127, command='dot', dir='/build/source/lib/plugins/doc/html/', arguments='-Tpng -Tcmapx -O inherit_graph_2.dot'
-sh: dot: not found
-sh: dot: not found
-sh: dot: not found
```
---
 pkgs/development/libraries/signond/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/signond/default.nix b/pkgs/development/libraries/signond/default.nix
index 5339947dce60..948172a07746 100644
--- a/pkgs/development/libraries/signond/default.nix
+++ b/pkgs/development/libraries/signond/default.nix
@@ -6,6 +6,7 @@
   qtbase,
   wrapQtAppsHook,
   doxygen,
+  graphviz,
 }:
 
 stdenv.mkDerivation {
@@ -23,6 +24,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     qmake
     doxygen
+    graphviz
     wrapQtAppsHook
   ];
 
