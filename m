From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libapparmor: fix python bindings detection when cross-compiling
Date: Wed, 25 Nov 2026 11:00:29 +0000
Message-ID: <592986.patch.f8c0940d3b31@nixpkgs.nixlore.dev>
In-Reply-To: <592986@nixpkgs.nixlore.dev>
References: <592986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592986/commits/f8c0940d3b314e47b41a99f01119f287f61d84e9
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Neon
---
 pkgs/by-name/li/libapparmor/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
index f9b890a4c490..124a69cbca11 100644
--- a/pkgs/by-name/li/libapparmor/package.nix
+++ b/pkgs/by-name/li/libapparmor/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  buildPackages,
   fetchFromGitLab,
   fetchpatch,
   autoreconfHook,
@@ -14,10 +15,7 @@
   perl,
   withPython ?
     # static can't load python libraries
-    !stdenv.hostPlatform.isStatic
-    && lib.meta.availableOn stdenv.hostPlatform python3Packages.python
-    # m4 python include script fails if cpu bit depth is different across machines
-    && stdenv.hostPlatform.parsed.cpu.bits == stdenv.buildPlatform.parsed.cpu.bits,
+    !stdenv.hostPlatform.isStatic && lib.meta.availableOn stdenv.hostPlatform python3Packages.python,
   python3Packages,
   swig,
   ncurses,
@@ -77,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.setuptools
   ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = lib.optionals withPython [
     python3Packages.pythonImportsCheckHook
   ];
 
@@ -96,6 +94,16 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature withPython "python")
   ];
 
+  env = lib.optionalAttrs (withPython && stdenv.hostPlatform != stdenv.buildPlatform) {
+    # m4/ac_python_devel.m4 falls back to build-platform python3-config in PATH
+    # when no prefixed <host>-python3-config exists. Wrap host's python3-config
+    # with build bash so it runs even when host binaries are non-executable
+    # while returning host include and library flags.
+    PYTHON_CONFIG = buildPackages.writeShellScript "python3-config" ''
+      exec ${lib.getExe buildPackages.bashNonInteractive} ${lib.getBin python3Packages.python}/bin/python3-config "$@"
+    '';
+  };
+
   doCheck = withPerl && withPython;
 
   checkInputs = [ dejagnu ];
