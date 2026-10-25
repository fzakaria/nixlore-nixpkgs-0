From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] kzipmix: migrate to by-name
Date: Sun, 25 Oct 2026 02:02:44 +0000
Message-ID: <578599.patch.f5268af27530@nixpkgs.nixlore.dev>
In-Reply-To: <578599@nixpkgs.nixlore.dev>
References: <578599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578599/commits/f5268af27530707d635f7a23ae75e73c4da7533d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kz/kzipmix/package.nix        | 32 ++++++++++++++++++++++
 pkgs/tools/compression/kzipmix/default.nix | 30 --------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/kz/kzipmix/package.nix
 delete mode 100644 pkgs/tools/compression/kzipmix/default.nix

diff --git a/pkgs/by-name/kz/kzipmix/package.nix b/pkgs/by-name/kz/kzipmix/package.nix
new file mode 100644
index 000000000000..86c651a88fa8
--- /dev/null
+++ b/pkgs/by-name/kz/kzipmix/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  pkgsi686Linux,
+}:
+
+let
+  stdenv = pkgsi686Linux.stdenv;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kzipmix";
+  version = "20200115";
+
+  src = pkgsi686Linux.fetchurl {
+    url = "https://www.jonof.id.au/files/kenutils/kzipmix-${finalAttrs.version}-linux.tar.gz";
+    hash = "sha256-ePgye0D6/ED53zx6xffLnYhkjed7SPU4BLOZQr9E3yA=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp amd64/{kzip,zipmix} $out/bin
+
+    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $out/bin/kzip
+    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $out/bin/zipmix
+  '';
+
+  meta = {
+    description = "Tool that aggressively optimizes the sizes of Zip archives";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    homepage = "http://advsys.net/ken/utils.htm";
+  };
+})
diff --git a/pkgs/tools/compression/kzipmix/default.nix b/pkgs/tools/compression/kzipmix/default.nix
deleted file mode 100644
index 0e3206c91715..000000000000
--- a/pkgs/tools/compression/kzipmix/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kzipmix";
-  version = "20200115";
-
-  src = fetchurl {
-    url = "https://www.jonof.id.au/files/kenutils/kzipmix-${version}-linux.tar.gz";
-    hash = "sha256-ePgye0D6/ED53zx6xffLnYhkjed7SPU4BLOZQr9E3yA=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp amd64/{kzip,zipmix} $out/bin
-
-    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $out/bin/kzip
-    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $out/bin/zipmix
-  '';
-
-  meta = {
-    description = "Tool that aggressively optimizes the sizes of Zip archives";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    homepage = "http://advsys.net/ken/utils.htm";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4860a507b59..a54f527e9617 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2220,8 +2220,6 @@ with pkgs;
 
   lagrange-tui = lagrange.override { enableTUI = true; };
 
-  kzipmix = pkgsi686Linux.callPackage ../tools/compression/kzipmix { };
-
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
