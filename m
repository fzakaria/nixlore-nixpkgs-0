From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] pcre2: move to by-name
Date: Mon, 14 Sep 2026 05:07:16 +0000
Message-ID: <563094.patch.799a659feb97@nixpkgs.nixlore.dev>
In-Reply-To: <563094@nixpkgs.nixlore.dev>
References: <563094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563094/commits/799a659feb9798705355744dc66452f024cc959b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8352894ea4631d22e23055012a730686ecb746be)
---
 pkgs/by-name/pc/pcre2/package.nix            | 59 ++++++++++++++++++++
 pkgs/development/libraries/pcre2/default.nix | 59 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 59 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/pc/pcre2/package.nix
 delete mode 100644 pkgs/development/libraries/pcre2/default.nix

diff --git a/pkgs/by-name/pc/pcre2/package.nix b/pkgs/by-name/pc/pcre2/package.nix
new file mode 100644
index 000000000000..362f78bad0e3
--- /dev/null
+++ b/pkgs/by-name/pc/pcre2/package.nix
@@ -0,0 +1,59 @@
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
+  version = "10.47";
+
+  src = fetchurl {
+    url = "https://github.com/PCRE2Project/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";
+    hash = "sha256-R/6MmUYSUNQviebo/a66naBXhV0G63/AjZygP9CNe8c=";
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
+    changelog = "https://github.com/PCRE2Project/pcre2/releases/tag/pcre2-${version}";
+    description = "Perl Compatible Regular Expressions";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ttuegel ];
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
index 362f78bad0e3..000000000000
--- a/pkgs/development/libraries/pcre2/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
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
-  version = "10.47";
-
-  src = fetchurl {
-    url = "https://github.com/PCRE2Project/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";
-    hash = "sha256-R/6MmUYSUNQviebo/a66naBXhV0G63/AjZygP9CNe8c=";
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
-    changelog = "https://github.com/PCRE2Project/pcre2/releases/tag/pcre2-${version}";
-    description = "Perl Compatible Regular Expressions";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ttuegel ];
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
index 5a349d016453..9c582b61a55e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6830,8 +6830,6 @@ with pkgs;
   # pcre32 seems unused
   pcre-cpp = pcre.override { variant = "cpp"; };
 
-  pcre2 = callPackage ../development/libraries/pcre2 { };
-
   inherit
     (callPackage ../development/libraries/physfs {
     })
