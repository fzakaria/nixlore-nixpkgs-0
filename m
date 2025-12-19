From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler: expand hadrianFlags / configureFlags for structuredAttrs
Date: Fri, 19 Dec 2025 21:33:29 +0000
Message-ID: <472517.patch.2f79de946a5b@nixpkgs.nixlore.dev>
In-Reply-To: <472517@nixpkgs.nixlore.dev>
References: <472517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472517/commits/2f79de946a5bd9fd7caa250d8934877017e4ca37
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index e32880fb02b7..5cfdf674d20b 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -753,10 +753,10 @@ stdenv.mkDerivation (
       runHook preBuild
 
       # hadrianFlagsArray is created in preConfigure
-      echo "hadrianFlags: $hadrianFlags ''${hadrianFlagsArray[@]}"
+      echo "hadrianFlags: ''${hadrianFlags[@]} ''${hadrianFlagsArray[@]}"
 
       # We need to go via the bindist for installing
-      hadrian $hadrianFlags "''${hadrianFlagsArray[@]}" binary-dist-dir
+      hadrian ''${hadrianFlags[@]} "''${hadrianFlagsArray[@]}" binary-dist-dir
 
       runHook postBuild
     '';
@@ -796,7 +796,7 @@ stdenv.mkDerivation (
       export OtoolCmd=$OTOOL
     ''
     + ''
-      $configureScript $configureFlags "''${configureFlagsArray[@]}"
+      $configureScript ''${configureFlags[@]} "''${configureFlagsArray[@]}"
     '';
 
     postInstall = ''
