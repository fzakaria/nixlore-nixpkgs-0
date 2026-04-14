From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ipmicfg: remove, superseded by saa
Date: Tue, 14 Apr 2026 20:51:31 +0000
Message-ID: <510096.patch.1d5f700dcc72@nixpkgs.nixlore.dev>
In-Reply-To: <510096@nixpkgs.nixlore.dev>
References: <510096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510096/commits/1d5f700dcc72002f251ef899ddd0e226aaefdb94
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipmicfg/package.nix | 39 -----------------------------
 pkgs/by-name/sa/saa/package.nix     |  4 ++-
 2 files changed, 3 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/ip/ipmicfg/package.nix

diff --git a/pkgs/by-name/ip/ipmicfg/package.nix b/pkgs/by-name/ip/ipmicfg/package.nix
deleted file mode 100644
index ddc0d7c5723d..000000000000
--- a/pkgs/by-name/ip/ipmicfg/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ipmicfg";
-  version = "1.34.0";
-  buildVersion = "220906";
-
-  src = fetchzip {
-    url = "https://www.supermicro.com/Bios/sw_download/481/IPMICFG_${version}_build.${buildVersion}.zip";
-    hash = "sha256-ZumCXuR7M2Ep7maBOBFk0UsxyRo4fBkf+9AVmkz4AF0=";
-  };
-
-  installPhase = ''
-    mkdir -p "$out/bin" "$out/opt/ipmicfg"
-    cp Linux/64bit/* "$out/opt/ipmicfg"
-
-    patchelf \
-       --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-       --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc ]}" \
-       "$out/opt/ipmicfg/IPMICFG-Linux.x86_64"
-
-    ln -s "$out/opt/ipmicfg/IPMICFG-Linux.x86_64" "$out/bin/ipmicfg"
-  '';
-
-  dontPatchShebangs = true; # There are no scripts and it complains about null bytes.
-
-  meta = {
-    description = "Supermicro IPMI configuration tool";
-    homepage = "http://www.supermicro.com/products/nfo/ipmi.cfm";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ sorki ];
-  };
-}
diff --git a/pkgs/by-name/sa/saa/package.nix b/pkgs/by-name/sa/saa/package.nix
index 8e0501adf32f..9db659544452 100644
--- a/pkgs/by-name/sa/saa/package.nix
+++ b/pkgs/by-name/sa/saa/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
   dontPatchShebangs = true;
   autoPatchelfIgnoreMissingDeps = [ "*" ];
 
@@ -50,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
     ];
-    maintainers = with lib.maintainers; [ sorki ];
+    maintainers = with lib.maintainers; [ youhaveme9 ];
     mainProgram = "saa";
   };
 })
