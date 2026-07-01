From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] koboldcpp: add install checks
Date: Wed, 01 Jul 2026 09:26:35 +0000
Message-ID: <537338.patch.ba4e4c8f5c59@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338/commits/ba4e4c8f5c59bfc45238b68918601d3531a33c81
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/package.nix | 61 +++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index ad543ffa0844..74eca3990614 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -30,6 +30,7 @@
   vulkan-tools,
   metalSupport ? false,
   nix-update-script,
+  versionCheckHook,
   xdg-utils,
   xterm,
 }:
@@ -163,6 +164,22 @@ let
     };
 
   builtLibraries = if metalSupport then lib.remove "koboldcpp_failsafe" libraries else libraries;
+
+  allBackendLibraries = [
+    "koboldcpp_default"
+    "koboldcpp_failsafe"
+    "koboldcpp_noavx2"
+    "koboldcpp_cublas"
+    "koboldcpp_hipblas"
+    "koboldcpp_vulkan"
+    "koboldcpp_vulkan_failsafe"
+    "koboldcpp_vulkan_noavx2"
+  ];
+
+  # libcuda is supplied by the host driver and is unavailable in the
+  # build sandbox. Every other installed backend can be load-tested
+  # hermetically
+  loadableLibraries = lib.remove "koboldcpp_cublas" libraries;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
@@ -313,6 +330,50 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     ln -s ../libexec/koboldcpp/koboldcpp "$out/bin/koboldcpp"
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = effectiveStdenv.buildPlatform.canExecute effectiveStdenv.hostPlatform;
+  versionCheckProgramArg = "--version";
+
+  postInstallCheck = ''
+    # Exercise CLI parsing separately from the resource checks
+    helpOutput="$("$out/bin/koboldcpp" --help)"
+    echo "$helpOutput" | grep -F -- '--usecuda'
+    echo "$helpOutput" | grep -F -- '--usevulkan'
+    echo "$helpOutput" | grep -F -- '--gpulayers'
+
+    # Check packaged runtime resources and the standalone JSON converter
+    installDir="$out/libexec/koboldcpp"
+    test -f "$installDir/json_to_gbnf.py"
+    test -f "$installDir/embd_res/lcpp.gz.embd"
+    test -f "$installDir/kcpp_adapters/AutoGuess.json"
+    PYTHONPATH="$installDir" ${python3Packages.python.interpreter} -c \
+      'from json_to_gbnf import SchemaConverter'
+
+    # Verify every selected backend was installed
+    ${lib.concatMapStringsSep "\n" (name: ''
+      test -f "$installDir/${name}.so"
+    '') libraries}
+
+    # Load every backend whose driver dependencies are available in the sandbox
+    ${lib.concatMapStringsSep "\n" (name: ''
+      ${python3Packages.python.interpreter} -c \
+        'import ctypes, sys; ctypes.CDLL(sys.argv[1])' \
+        "$installDir/${name}.so"
+    '') loadableLibraries}
+
+    # Reject backend libraries that the selected variant should not contain
+    ${lib.concatMapStringsSep "\n" (name: ''
+      test ! -e "$installDir/${name}.so"
+    '') (lib.subtractLists libraries allBackendLibraries)}
+
+    ${lib.optionalString metalSupport ''
+      # Metal compiles these shader sources and their shared headers at runtime
+      for resource in kernels/*; do
+        test -f "$installDir/$resource"
+      done
+    ''}
+  '';
+
   requiredSystemFeatures = lib.optionals rocmSupport [ "big-parallel" ];
 
   passthru.updateScript = nix-update-script { };
