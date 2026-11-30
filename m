From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart.native_natural_sort: init
Date: Mon, 30 Nov 2026 12:04:05 +0000
Message-ID: <595533.patch.7c42346788ad@nixpkgs.nixlore.dev>
In-Reply-To: <595533@nixpkgs.nixlore.dev>
References: <595533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595533/commits/7c42346788adae4fe789e0cbc4ca4f35f1ef1aa3
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  1 +
 .../native_natural_sort/default.nix           | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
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
index 000000000000..21f43e2f2c88
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/native_natural_sort/default.nix
@@ -0,0 +1,37 @@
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
+  # directories and never consults LD_LIBRARY_PATH. On NixOS ICU lives in the
+  # store, so Flutter apps using this package crash with
+  # "LinuxCollationLoader: no libicui18n.so found on the system"
+  # (https://github.com/NixOS/nixpkgs/issues/556264).
+  #
+  # Add nixpkgs' ICU to the scanned directories. The resulting string ends up
+  # in the release AOT snapshot (libapp.so), so ICU stays in the closure
+  # without a runtimeDependencies hook. Try every discovered library, not just
+  # the first: on a non-NixOS host a broken system ICU can sort ahead of ours.
+  postPatch = ''
+    substituteInPlace lib/src/linux/collation_ffi.dart \
+      --replace-fail "'/app/lib', // Flatpak runtime layout" "'/app/lib', '${icu}/lib'," \
+      --replace-fail "if (discovered.isNotEmpty) discovered.first," "...discovered,"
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
