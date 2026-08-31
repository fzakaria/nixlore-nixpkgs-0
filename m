From: "ZeHuaJun" <zehuajun@zehuajun.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart.native_natural_sort: init
Date: Mon, 31 Aug 2026 16:52:11 +0000
Message-ID: <558471.patch.1e86aea18462@nixpkgs.nixlore.dev>
In-Reply-To: <558471@nixpkgs.nixlore.dev>
References: <558471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558471/commits/1e86aea18462a74259bfc6921157569801f52351
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

native_natural_sort's Linux backend (LinuxCollationLoader) only scans a
few hard-coded system directories for libicui18n.so and never consults
LD_LIBRARY_PATH, so Flutter apps using this package crash on NixOS with
"no libicui18n.so found on the system".  Point its search path at the ICU
in the Nix store.

Fixes: https://github.com/NixOS/nixpkgs/issues/556264

Assisted-by: DeepSeek-V4.1-Flash
---
 .../dart/package-source-builders/default.nix  |  1 +
 .../native_natural_sort/default.nix           | 35 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/native_natural_sort/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index 44e83d9a4017..edc191ccdc99 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -13,6 +13,7 @@
   matrix = callPackage ./matrix { };
   media_kit = callPackage ./media_kit { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
+  native_natural_sort = callPackage ./native_natural_sort { };
   olm = callPackage ./olm { };
   pdfium_dart = callPackage ./pdfium_dart { };
   pdfium_flutter = callPackage ./pdfium_flutter { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/native_natural_sort/default.nix b/pkgs/development/compilers/dart/package-source-builders/native_natural_sort/default.nix
new file mode 100644
index 000000000000..150c4009e54f
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/native_natural_sort/default.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  icu,
+}:
+
+{ version, src, ... }:
+
+stdenv.mkDerivation {
+  pname = "native_natural_sort";
+  inherit version src;
+  inherit (src) passthru;
+
+  # The Linux backend (LinuxCollationLoader, see lib/src/linux/collation_ffi.dart)
+  # looks up libicui18n.so by scanning only a handful of hard-coded system
+  # directories and never consults LD_LIBRARY_PATH.  On NixOS ICU lives in the
+  # store, so Flutter apps using this package crash with
+  # "LinuxCollationLoader: no libicui18n.so found on the system"
+  # (https://github.com/NixOS/nixpkgs/issues/556264).
+  #
+  # Add nixpkgs' ICU to the scanned directories.  The resulting string ends up
+  # in the release AOT snapshot (libapp.so), so ICU stays in the closure
+  # without a runtimeDependencies hook.
+  postPatch = ''
+    substituteInPlace lib/src/linux/collation_ffi.dart \
+      --replace-fail "'/app/lib', // Flatpak runtime layout" "'/app/lib', '${icu}/lib',"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . "$out"
+
+    runHook postInstall
+  '';
+}
