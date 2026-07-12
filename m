From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] ripcord: clean up after `x86_64-darwin` drop
Date: Sun, 12 Jul 2026 20:02:23 +0000
Message-ID: <541168.patch.d3b1e8c67401@nixpkgs.nixlore.dev>
In-Reply-To: <541168@nixpkgs.nixlore.dev>
References: <541168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541168/commits/d3b1e8c674014d3bda029469b093c07e100338e5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/ripcord/darwin.nix     | 38 -------------------
 pkgs/top-level/all-packages.nix               |  6 +--
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/ripcord/darwin.nix

diff --git a/pkgs/applications/networking/instant-messengers/ripcord/darwin.nix b/pkgs/applications/networking/instant-messengers/ripcord/darwin.nix
deleted file mode 100644
index 030234b95fb5..000000000000
--- a/pkgs/applications/networking/instant-messengers/ripcord/darwin.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "ripcord";
-  version = "0.4.29";
-
-  src = fetchzip {
-    url = "https://cancel.fm/dl/Ripcord_Mac_${version}.zip";
-    sha256 = "sha256-v8iydjLBjFN5LuctpcBpEkhSICxPhLKzLjSASWtsQok=";
-    stripRoot = false;
-  };
-
-  dontBuild = true;
-  dontFixup = true; # modification is not allowed by the license https://cancel.fm/ripcord/shareware-redistribution/
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    cp -r $src/Ripcord.app $out/Applications/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Desktop chat client for Slack and Discord";
-    homepage = "https://cancel.fm/ripcord/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    # See: https://cancel.fm/ripcord/shareware-redistribution/
-    license = lib.licenses.unfreeRedistributable;
-    maintainers = with lib.maintainers; [ mikroskeem ];
-    platforms = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd203b155387..3fd56be961e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9321,11 +9321,7 @@ with pkgs;
 
   ringboard-wayland = callPackage ../by-name/ri/ringboard/package.nix { displayServer = "wayland"; };
 
-  ripcord =
-    if stdenv.hostPlatform.isLinux then
-      qt5.callPackage ../applications/networking/instant-messengers/ripcord { }
-    else
-      callPackage ../applications/networking/instant-messengers/ripcord/darwin.nix { };
+  ripcord = qt5.callPackage ../applications/networking/instant-messengers/ripcord { };
 
   inherit (callPackage ../applications/networking/cluster/rke2 { })
     rke2_1_33
