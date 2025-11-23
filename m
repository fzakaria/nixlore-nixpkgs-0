From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minijail,minijail-tools: refactor
Date: Sun, 23 Nov 2025 14:53:28 +0000
Message-ID: <464292.patch.7492ee15732c@nixpkgs.nixlore.dev>
In-Reply-To: <464292@nixpkgs.nixlore.dev>
References: <464292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464292/commits/7492ee15732c07e8257815026d6f6eacbc62e6f1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move packages from category hierarchy to pkgs/by-name
- Update minijail to use finalAttrs pattern
- Update minijail to use fetchFromGitiles tag attribute
- Update minijail-tools to use pyproject = true
- Update minijail-tools to use explicit build-system
- Improve string substitutions with --replace-fail
- Clean up meta attributes (remove 'with lib')
---
 pkgs/by-name/mi/minijail-tools/package.nix | 14 +++--
 pkgs/by-name/mi/minijail/package.nix       | 64 ++++++++++++++++++++++
 pkgs/tools/system/minijail/default.nix     | 64 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 4 files changed, 73 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/mi/minijail/package.nix
 delete mode 100644 pkgs/tools/system/minijail/default.nix

diff --git a/pkgs/by-name/mi/minijail-tools/package.nix b/pkgs/by-name/mi/minijail-tools/package.nix
index c050c48c7048..fd85d8900e2e 100644
--- a/pkgs/by-name/mi/minijail-tools/package.nix
+++ b/pkgs/by-name/mi/minijail-tools/package.nix
@@ -1,8 +1,8 @@
 {
   lib,
+  python3,
   python3Packages,
   pkgsBuildTarget,
-  pkgsBuildHost,
   minijail,
 }:
 
@@ -11,24 +11,28 @@ let
 in
 
 python3Packages.buildPythonApplication {
-  format = "setuptools";
+  pyproject = true;
   pname = "minijail-tools";
   inherit (minijail) version src;
 
   postPatch = ''
-    substituteInPlace Makefile --replace /bin/echo echo
+    substituteInPlace Makefile --replace-fail /bin/echo echo
   '';
 
+  build-system = [
+    python3Packages.setuptools
+  ];
+
   postConfigure = ''
     substituteInPlace tools/compile_seccomp_policy.py \
-        --replace "'constants.json'" "'$out/share/constants.json'"
+        --replace-fail "'constants.json'" "'$out/share/constants.json'"
   '';
 
   preBuild = ''
     make libconstants.gen.c libsyscalls.gen.c
     ${targetClang}/bin/${targetClang.targetPrefix}cc -S -emit-llvm \
         libconstants.gen.c libsyscalls.gen.c
-    ${pkgsBuildHost.python3.interpreter} tools/generate_constants_json.py \
+    ${python3.pythonOnBuildForHost.interpreter} tools/generate_constants_json.py \
         --output constants.json \
         libconstants.gen.ll libsyscalls.gen.ll
   '';
diff --git a/pkgs/by-name/mi/minijail/package.nix b/pkgs/by-name/mi/minijail/package.nix
new file mode 100644
index 000000000000..c2a72c604cd7
--- /dev/null
+++ b/pkgs/by-name/mi/minijail/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitiles,
+  libcap,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "minijail";
+  version = "2025.07.02";
+
+  src = fetchFromGitiles {
+    url = "https://chromium.googlesource.com/chromiumos/platform/minijail";
+    tag = "linux-v${finalAttrs.version}";
+    hash = "sha256-GRnr2O6ZpWtRDGJ6Am0XPT426Xh7wxTJsoEqyTUECYY=";
+  };
+
+  buildInputs = [ libcap ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  makeFlags = [
+    "ECHO=echo"
+    "LIBDIR=$(out)/lib"
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace /bin/echo echo
+    patchShebangs platform2_preinstall.sh
+  '';
+
+  # causes redefinition of _FORTIFY_SOURCE
+  hardeningDisable = [ "fortify3" ];
+
+  installPhase = ''
+    ./platform2_preinstall.sh ${finalAttrs.version} $out/include/chromeos
+
+    mkdir -p $out/lib/pkgconfig $out/include/chromeos $out/bin \
+        $out/share/minijail
+
+    cp -v *.so $out/lib
+    cp -v *.pc $out/lib/pkgconfig
+    cp -v libminijail.h scoped_minijail.h $out/include/chromeos
+    cp -v minijail0 $out/bin
+
+    installManPage minijail0.1 minijail0.5
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://chromium.googlesource.com/chromiumos/platform/minijail/+/refs/heads/main/README.md";
+    description = "Sandboxing library and application using Linux namespaces and capabilities";
+    changelog = "https://chromium.googlesource.com/chromiumos/platform/minijail/+/refs/tags/linux-v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      pcarrier
+      qyliss
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "minijail0";
+  };
+})
diff --git a/pkgs/tools/system/minijail/default.nix b/pkgs/tools/system/minijail/default.nix
deleted file mode 100644
index 4e687011ba33..000000000000
--- a/pkgs/tools/system/minijail/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitiles,
-  libcap,
-  installShellFiles,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "minijail";
-  version = "2025.07.02";
-
-  src = fetchFromGitiles {
-    url = "https://chromium.googlesource.com/chromiumos/platform/minijail";
-    rev = "linux-v${version}";
-    sha256 = "sha256-GRnr2O6ZpWtRDGJ6Am0XPT426Xh7wxTJsoEqyTUECYY=";
-  };
-
-  buildInputs = [ libcap ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  makeFlags = [
-    "ECHO=echo"
-    "LIBDIR=$(out)/lib"
-  ];
-
-  postPatch = ''
-    substituteInPlace Makefile --replace /bin/echo echo
-    patchShebangs platform2_preinstall.sh
-  '';
-
-  # causes redefinition of _FORTIFY_SOURCE
-  hardeningDisable = [ "fortify3" ];
-
-  installPhase = ''
-    ./platform2_preinstall.sh ${version} $out/include/chromeos
-
-    mkdir -p $out/lib/pkgconfig $out/include/chromeos $out/bin \
-        $out/share/minijail
-
-    cp -v *.so $out/lib
-    cp -v *.pc $out/lib/pkgconfig
-    cp -v libminijail.h scoped_minijail.h $out/include/chromeos
-    cp -v minijail0 $out/bin
-
-    installManPage minijail0.1 minijail0.5
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://chromium.googlesource.com/chromiumos/platform/minijail/+/refs/heads/main/README.md";
-    description = "Sandboxing library and application using Linux namespaces and capabilities";
-    changelog = "https://chromium.googlesource.com/chromiumos/platform/minijail/+/refs/tags/linux-v${version}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      pcarrier
-      qyliss
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "minijail0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c027bf9930b6..c710b9473bd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2965,8 +2965,6 @@ with pkgs;
 
   miniupnpd-nftables = callPackage ../tools/networking/miniupnpd { firewall = "nftables"; };
 
-  minijail = callPackage ../tools/system/minijail { };
-
   mir-qualia = callPackage ../tools/text/mir-qualia {
     pythonPackages = python3Packages;
   };
