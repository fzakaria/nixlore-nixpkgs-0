From: "Samuel Hopstock" <masrepus97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llef: Fix version parsing on Darwin
Date: Mon, 01 Dec 2025 08:14:19 +0000
Message-ID: <466761.patch.d80c5b20aacc@nixpkgs.nixlore.dev>
In-Reply-To: <466761@nixpkgs.nixlore.dev>
References: <466761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466761/commits/d80c5b20aacc593e01f75a837720de6f343a6ae8
X-GitHub-Login: Masrepus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/default.nix         |  2 +-
 .../llvm/common/lldb-plugins/llef.nix         | 44 ------------------
 .../lldb-plugins/llef/darwin-version.patch    | 13 ++++++
 .../llvm/common/lldb-plugins/llef/default.nix | 46 +++++++++++++++++++
 4 files changed, 60 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/compilers/llvm/common/lldb-plugins/llef.nix
 create mode 100644 pkgs/development/compilers/llvm/common/lldb-plugins/llef/darwin-version.patch
 create mode 100644 pkgs/development/compilers/llvm/common/lldb-plugins/llef/default.nix

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 806cf214b4ea..77e94ad7ff87 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -253,7 +253,7 @@ makeScopeWithSplicing' {
           {
             otherSplices = lib.mapAttrs (_: selfSplice: selfSplice.lldbPlugins or { }) otherSplices;
             f = selfLldbPlugins: {
-              llef = selfLldbPlugins.callPackage ./lldb-plugins/llef.nix { };
+              llef = selfLldbPlugins.callPackage ./lldb-plugins/llef { };
             };
           }
       );
diff --git a/pkgs/development/compilers/llvm/common/lldb-plugins/llef.nix b/pkgs/development/compilers/llvm/common/lldb-plugins/llef.nix
deleted file mode 100644
index eb4fe6753ee9..000000000000
--- a/pkgs/development/compilers/llvm/common/lldb-plugins/llef.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  lldb,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "llef";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "foundryzero";
-    repo = "llef";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-pAFjLaZi4Sjlq3evKT2IG+0/imf4Fp5bM2gknLKpRvs=";
-  };
-
-  dontBuild = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/llef
-    cp -r llef.py arch commands common handlers $out/share/llef
-    makeWrapper ${lib.getExe lldb} $out/bin/llef \
-      --add-flags "-o 'settings set stop-disassembly-display never'" \
-      --add-flags "-o \"command script import $out/share/llef/llef.py\""
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "LLEF is a plugin for LLDB to make it more useful for RE and VR";
-    homepage = "https://github.com/foundryzero/llef";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ nrabulinski ];
-    mainProgram = "llef";
-  };
-})
diff --git a/pkgs/development/compilers/llvm/common/lldb-plugins/llef/darwin-version.patch b/pkgs/development/compilers/llvm/common/lldb-plugins/llef/darwin-version.patch
new file mode 100644
index 000000000000..4cc7a1b55079
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/lldb-plugins/llef/darwin-version.patch
@@ -0,0 +1,13 @@
+diff --git a/llef.py b/llef.py
+index 7f3adf4..8ca36c5 100644
+--- a/llef.py
++++ b/llef.py
+@@ -54,7 +54,7 @@ def __lldb_init_module(debugger: SBDebugger, _: Dict[Any, Any]) -> None:
+         handler.lldb_self_register(debugger, "llef")
+ 
+     LLEFState.platform = platform.system()
+-    if LLEFState.platform == "Darwin":
++    if False and LLEFState.platform == "Darwin": # Nix lldb on Darwin also follows the "regular" version scheme
+         # Getting Clang version (e.g.  lldb-1600.0.36.3)
+         LLEFState.version = [int(x) for x in debugger.GetVersionString().split()[0].split("-")[1].split(".")]
+     else:
diff --git a/pkgs/development/compilers/llvm/common/lldb-plugins/llef/default.nix b/pkgs/development/compilers/llvm/common/lldb-plugins/llef/default.nix
new file mode 100644
index 000000000000..cf9340b8a7c2
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/lldb-plugins/llef/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  lldb,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "llef";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "foundryzero";
+    repo = "llef";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pAFjLaZi4Sjlq3evKT2IG+0/imf4Fp5bM2gknLKpRvs=";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  patches = [ ./darwin-version.patch ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/llef
+    cp -r llef.py arch commands common handlers $out/share/llef
+    makeWrapper ${lib.getExe lldb} $out/bin/llef \
+      --add-flags "-o 'settings set stop-disassembly-display never'" \
+      --add-flags "-o \"command script import $out/share/llef/llef.py\""
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "LLEF is a plugin for LLDB to make it more useful for RE and VR";
+    homepage = "https://github.com/foundryzero/llef";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ nrabulinski ];
+    mainProgram = "llef";
+  };
+})
