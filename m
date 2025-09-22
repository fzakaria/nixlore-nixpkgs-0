From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] fffuu: use sourceRoot instead of cd-ing in preCompileBuildDriver
Date: Mon, 22 Sep 2025 12:33:32 +0000
Message-ID: <445213.patch.ee751e3bdbdf@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/ee751e3bdbdf74d6a5dcfb1e7a6fde6a71cd5461
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(prePatch assumes it is executed in the same directory as the cabal
file.)
---
 pkgs/tools/misc/fffuu/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/fffuu/default.nix b/pkgs/tools/misc/fffuu/default.nix
index 2b6172d852fc..9a9d57f15425 100644
--- a/pkgs/tools/misc/fffuu/default.nix
+++ b/pkgs/tools/misc/fffuu/default.nix
@@ -16,17 +16,17 @@ mkDerivation {
     sha256 = "1qc7p44dqja6qrjbjdc2xn7n9v41j5v59sgjnxjj5k0mxp58y1ch";
   };
 
+  postUnpack = ''
+    sourceRoot="$sourceRoot/haskell_tool"
+  '';
+
   postPatch = ''
-    substituteInPlace haskell_tool/fffuu.cabal \
+    substituteInPlace fffuu.cabal \
       --replace "containers >=0.5 && <0.6" "containers >= 0.6" \
       --replace "optparse-generic >= 1.2.3 && < 1.3" "optparse-generic >= 1.2.3" \
       --replace "split >= 0.2.3 && <= 0.2.4" "split >= 0.2.3"
   '';
 
-  preCompileBuildDriver = ''
-    cd haskell_tool
-  '';
-
   isLibrary = false;
 
   isExecutable = true;
