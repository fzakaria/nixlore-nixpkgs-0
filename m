From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] fbc: clean up after `x86_64-darwin` drop
Date: Sun, 12 Jul 2026 20:02:25 +0000
Message-ID: <541168.patch.f38248e85001@nixpkgs.nixlore.dev>
In-Reply-To: <541168@nixpkgs.nixlore.dev>
References: <541168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541168/commits/f38248e8500182ce4f42aa6ddf8d31c3ba71ac2f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fbc/mac-bin.nix | 36 ----------------------
 pkgs/top-level/all-packages.nix            |  6 +---
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/compilers/fbc/mac-bin.nix

diff --git a/pkgs/development/compilers/fbc/mac-bin.nix b/pkgs/development/compilers/fbc/mac-bin.nix
deleted file mode 100644
index 13c95fe18aae..000000000000
--- a/pkgs/development/compilers/fbc/mac-bin.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "fbc-mac-bin";
-  version = "1.06-darwin-wip20160505";
-
-  src = fetchzip {
-    url = "https://tmc.castleparadox.com/temp/fbc-${version}.tar.bz2";
-    sha256 = "sha256-hD3SRUkk50sf0MhhgHNMvBoJHTKz/71lyFxaAXM4/qI=";
-  };
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -R * $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://rpg.hamsterrepublic.com/ohrrpgce/Compiling_in_Mac_OS_X";
-    description = "FreeBASIC, a multi-platform BASIC Compiler (precompiled Darwin build by OHRRPGCE team)";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.gpl2Plus; # runtime & graphics libraries are LGPLv2+ w/ static linking exception
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-    platforms = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fd56be961e0..beb553b86ccc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3256,11 +3256,7 @@ with pkgs;
   };
   fasm-bin = callPackage ../development/compilers/fasm/bin.nix { };
 
-  fbc =
-    if stdenv.hostPlatform.isDarwin then
-      callPackage ../development/compilers/fbc/mac-bin.nix { }
-    else
-      callPackage ../development/compilers/fbc { };
+  fbc = callPackage ../development/compilers/fbc { };
 
   filecheck = with python3Packages; toPythonApplication filecheck;
 
