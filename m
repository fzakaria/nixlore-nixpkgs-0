From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ipu7-camera-bins: init at 20260629_1
Date: Wed, 15 Jul 2026 05:37:19 +0000
Message-ID: <542085.patch.fcee1c6ba31b@nixpkgs.nixlore.dev>
In-Reply-To: <542085@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085/commits/fcee1c6ba31b6fc09aaf28f84fe4cab714831e82
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Ao Li <aoli.al@hotmail.com>
Co-Authored-By: Atlas Yu <pseudoc@163.com>
---
 pkgs/by-name/ip/ipu7-camera-bins/package.nix | 74 ++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ip/ipu7-camera-bins/package.nix

diff --git a/pkgs/by-name/ip/ipu7-camera-bins/package.nix b/pkgs/by-name/ip/ipu7-camera-bins/package.nix
new file mode 100644
index 000000000000..7652c2be96c4
--- /dev/null
+++ b/pkgs/by-name/ip/ipu7-camera-bins/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  expat,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ipu7-camera-bins";
+  version = "20260629_1";
+
+  src = fetchFromGitHub {
+    repo = "ipu7-camera-bins";
+    owner = "intel";
+    rev = finalAttrs.version;
+    hash = "sha256-LjiqxlQKDLArgK2puxlyTpLPtL6QN6P/xWO2asPTLig=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+    expat
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp --no-preserve=mode --recursive \
+      lib \
+      include \
+      $out/
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for lib in $out/lib/lib*${stdenv.hostPlatform.extensions.sharedLibrary}*; do
+      lib=''${lib##*/}
+      target=$out/lib/''${lib%.*}
+      if [ ! -e "$target" ]; then
+        ln -s "$lib" "$target"
+      fi
+    done
+
+    for pcfile in $out/lib/pkgconfig/*.pc; do
+      substituteInPlace $pcfile \
+        --replace-quiet 'prefix=/usr' "prefix=$out"
+    done
+  '';
+
+  meta = {
+    description = "IPU firmware and proprietary image processing libraries";
+    homepage = "https://github.com/intel/ipu7-camera-bins";
+    license = lib.licenses.issl;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryFirmware
+    ];
+    maintainers = [
+      lib.maintainers.aoli-al
+      lib.maintainers.pseudocc
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
