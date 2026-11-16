From: "piyush-1337" <piyushkatkar9421@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clice: init at 1.0.0
Date: Mon, 16 Nov 2026 15:55:09 +0000
Message-ID: <589075.patch.af0a86c11c1b@nixpkgs.nixlore.dev>
In-Reply-To: <589075@nixpkgs.nixlore.dev>
References: <589075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589075/commits/af0a86c11c1b3f175994979e6630330d6d6711a1
X-GitHub-Login: piyush-1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.8 Flash
---
 pkgs/by-name/cl/clice/package.nix | 94 +++++++++++++++++++++++++++++++
 pkgs/by-name/cl/clice/wrapper     | 48 ++++++++++++++++
 2 files changed, 142 insertions(+)
 create mode 100644 pkgs/by-name/cl/clice/package.nix
 create mode 100644 pkgs/by-name/cl/clice/wrapper

diff --git a/pkgs/by-name/cl/clice/package.nix b/pkgs/by-name/cl/clice/package.nix
new file mode 100644
index 000000000000..0fd431c750e1
--- /dev/null
+++ b/pkgs/by-name/cl/clice/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  llvmPackages,
+  runtimeShell,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  version = "1.0.0";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://github.com/clice-io/clice/releases/download/v${version}/clice-${version}.x86_64-unknown-linux-gnu.tar.gz";
+      hash = "sha256-ndGBqsnIHK52slXpU9ohyeYD/FtAZEfrJsler2ftlpo=";
+    };
+    aarch64-linux = {
+      url = "https://github.com/clice-io/clice/releases/download/v${version}/clice-${version}.aarch64-unknown-linux-gnu.tar.gz";
+      hash = "sha256-t+ts5lr7nNxSKdrfGxpWFIXc2ykqBtaIV81gl3FvCLo=";
+    };
+    aarch64-darwin = {
+      url = "https://github.com/clice-io/clice/releases/download/v${version}/clice-${version}.aarch64-apple-darwin.tar.gz";
+      hash = "sha256-lBrNbsTHRkRKVABkUiCc0O+Y9aNO7lCJUgAWxApB+Cw=";
+    };
+  };
+
+  srcInfo =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit version;
+  pname = "clice";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl srcInfo;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r bin lib $out/
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    mv $out/bin/clice $out/bin/.clice-wrapped
+    substitute ${./wrapper} $out/bin/clice \
+      --replace-fail '@clang@' '${llvmPackages.clang}' \
+      --replace-fail '@shell@' '${runtimeShell}' \
+      --replace-fail '@out@' "$out"
+    chmod --reference=$out/bin/.clice-wrapped $out/bin/clice
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/clice";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "C/C++ language server built on LLVM/Clang";
+    longDescription = ''
+      clice is a C/C++ language server designed to go beyond clangd and ccls.
+      It features multi-process compilation, C++20 named module support,
+      compilation contexts, and built-in command-line tools for indexing,
+      linting, formatting, querying, and refactoring.
+    '';
+    homepage = "https://github.com/clice-io/clice";
+    changelog = "https://github.com/clice-io/clice/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ piyush-1337 ];
+    mainProgram = "clice";
+    platforms = builtins.attrNames sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/cl/clice/wrapper b/pkgs/by-name/cl/clice/wrapper
new file mode 100644
index 000000000000..fdf8cd11eeea
--- /dev/null
+++ b/pkgs/by-name/cl/clice/wrapper
@@ -0,0 +1,48 @@
+#!@shell@
+
+buildcpath() {
+  local path after
+  while (( $# )); do
+    case $1 in
+        -isystem)
+            shift
+            path=$path${path:+':'}$1
+            ;;
+        -idirafter)
+            shift
+            after=$after${after:+':'}$1
+            ;;
+    esac
+    shift
+  done
+  echo $path${after:+':'}$after
+}
+
+buildcpluspath() {
+  local path after
+  while (( $# )); do
+    case $1 in
+        -isystem|-cxx-isystem)
+            shift
+            path=$path${path:+':'}$1
+            ;;
+        -idirafter)
+            shift
+            after=$after${after:+':'}$1
+            ;;
+    esac
+    shift
+  done
+  echo $path${after:+':'}$after
+}
+
+export C_INCLUDE_PATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
+                                                        $(<@clang@/nix-support/libc-cflags))
+
+export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpluspath ${NIX_CFLAGS_COMPILE} \
+                                                                                           $(<@clang@/nix-support/libcxx-cxxflags) \
+                                                                                           $(<@clang@/nix-support/libc-cflags))
+
+export PATH="${PATH:+${PATH}:}@clang@/bin"
+
+exec @out@/bin/.clice-wrapped "$@"
