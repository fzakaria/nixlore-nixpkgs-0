From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre2: move to by-name
Date: Wed, 08 Jul 2026 16:55:55 +0000
Message-ID: <539671.patch.8352894ea463@nixpkgs.nixlore.dev>
In-Reply-To: <539671@nixpkgs.nixlore.dev>
References: <539671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539671/commits/8352894ea4631d22e23055012a730686ecb746be
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcre2/package.nix            | 58 ++++++++++++++++++++
 pkgs/development/libraries/pcre2/default.nix | 58 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/pc/pcre2/package.nix
 delete mode 100644 pkgs/development/libraries/pcre2/default.nix

diff --git a/pkgs/by-name/pc/pcre2/package.nix b/pkgs/by-name/pc/pcre2/package.nix
new file mode 100644
index 000000000000..72bdfea351c2
--- /dev/null
+++ b/pkgs/by-name/pc/pcre2/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  updateAutotoolsGnuConfigScriptsHook,
+  # Causes consistent segfaults on ELFv1 PPC64 when trying to use Perl regex in gnugrep
+  # https://github.com/PCRE2Project/pcre2/issues/762
+  withJitSealloc ? !(stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isAbiElfv1),
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pcre2";
+  version = "10.46";
+
+  src = fetchurl {
+    url = "https://github.com/PhilipHazel/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";
+    hash = "sha256-FfvFq6a+7gsXrssEYCrjlDI5OroevY45t8q/fbiDKZ8=";
+  };
+
+  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+
+  configureFlags = [
+    "--enable-pcre2-16"
+    "--enable-pcre2-32"
+    # only enable jit on supported platforms which excludes Apple Silicon, see https://github.com/zherczeg/sljit/issues/51
+    "--enable-jit=${if stdenv.hostPlatform.isS390x then "no" else "auto"}"
+  ]
+  # fix pcre jit in systemd units that set MemoryDenyWriteExecute=true like gitea
+  ++ lib.optional withJitSealloc "--enable-jit-sealloc";
+
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+    "doc"
+    "man"
+    "devdoc"
+  ];
+
+  postFixup = ''
+    moveToOutput bin/pcre2-config "$dev"
+  '';
+
+  meta = {
+    homepage = "https://www.pcre.org/";
+    description = "Perl Compatible Regular Expressions";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+    pkgConfigModules = [
+      "libpcre2-posix"
+      "libpcre2-8"
+      "libpcre2-16"
+      "libpcre2-32"
+    ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "pcre" version;
+  };
+}
diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
deleted file mode 100644
index 72bdfea351c2..000000000000
--- a/pkgs/development/libraries/pcre2/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  updateAutotoolsGnuConfigScriptsHook,
-  # Causes consistent segfaults on ELFv1 PPC64 when trying to use Perl regex in gnugrep
-  # https://github.com/PCRE2Project/pcre2/issues/762
-  withJitSealloc ? !(stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isAbiElfv1),
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pcre2";
-  version = "10.46";
-
-  src = fetchurl {
-    url = "https://github.com/PhilipHazel/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";
-    hash = "sha256-FfvFq6a+7gsXrssEYCrjlDI5OroevY45t8q/fbiDKZ8=";
-  };
-
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
-
-  configureFlags = [
-    "--enable-pcre2-16"
-    "--enable-pcre2-32"
-    # only enable jit on supported platforms which excludes Apple Silicon, see https://github.com/zherczeg/sljit/issues/51
-    "--enable-jit=${if stdenv.hostPlatform.isS390x then "no" else "auto"}"
-  ]
-  # fix pcre jit in systemd units that set MemoryDenyWriteExecute=true like gitea
-  ++ lib.optional withJitSealloc "--enable-jit-sealloc";
-
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-    "doc"
-    "man"
-    "devdoc"
-  ];
-
-  postFixup = ''
-    moveToOutput bin/pcre2-config "$dev"
-  '';
-
-  meta = {
-    homepage = "https://www.pcre.org/";
-    description = "Perl Compatible Regular Expressions";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-    pkgConfigModules = [
-      "libpcre2-posix"
-      "libpcre2-8"
-      "libpcre2-16"
-      "libpcre2-32"
-    ];
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "pcre" version;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cd03901f62a..dfd834aec0c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6508,8 +6508,6 @@ with pkgs;
   # pcre32 seems unused
   pcre-cpp = pcre.override { variant = "cpp"; };
 
-  pcre2 = callPackage ../development/libraries/pcre2 { };
-
   inherit
     (callPackage ../development/libraries/physfs {
     })
