From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] r2ghidra: init at 6.1.8
Date: Sun, 05 Jul 2026 01:56:04 +0000
Message-ID: <538556.patch.d82182387644@nixpkgs.nixlore.dev>
In-Reply-To: <538556@nixpkgs.nixlore.dev>
References: <538556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538556/commits/d82182387644b3b22a78e9cd2f2c032813407fba
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deep integration of the Ghidra decompiler into radare2, providing the
`pdg` command. Vendors ghidra-native (fetched per r2ghidra's own
subprojects/ghidra-native.wrap pin) since meson's wrap-git mechanism
needs network access at configure time; patches and the subproject's
meson.build are taken from r2ghidra's own subprojects/packagefiles so
nothing needs to be vendored into nixpkgs itself.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
Signed-off-by: Theo Paris <theo@theoparis.com>
---
 .../tools/analysis/radare2/default.nix        | 18 +++-
 .../tools/analysis/radare2/r2ghidra.nix       | 85 +++++++++++++++++++
 2 files changed, 102 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/analysis/radare2/r2ghidra.nix

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index 0819a899a1dd..30393b899fef 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -25,6 +25,7 @@
   vte,
   xxhash,
   zlib,
+  callPackage,
   useX11 ? false,
   rubyBindings ? false,
   luaBindings ? false,
@@ -138,7 +139,22 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "-v";
   doInstallCheck = true;
 
-  passthru.updateScript = ./update.sh;
+  passthru = rec {
+    updateScript = ./update.sh;
+
+    plugins = {
+      r2ghidra = callPackage ./r2ghidra.nix {
+        radare2 = finalAttrs.finalPackage;
+      };
+    };
+
+    withPlugins =
+      filter:
+      callPackage ./wrapper.nix {
+        radare2 = finalAttrs.finalPackage;
+        plugins = filter plugins;
+      };
+  };
 
   meta = {
     description = "UNIX-like reverse engineering framework and command-line toolset";
diff --git a/pkgs/development/tools/analysis/radare2/r2ghidra.nix b/pkgs/development/tools/analysis/radare2/r2ghidra.nix
new file mode 100644
index 000000000000..4e6b3fe3e5ae
--- /dev/null
+++ b/pkgs/development/tools/analysis/radare2/r2ghidra.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  radare2,
+  zlib,
+}:
+let
+  ghidra-native-src = fetchFromGitHub {
+    owner = "radareorg";
+    repo = "ghidra-native";
+    tag = "0.6.4";
+    hash = "sha256-DFvHM/erGE9wFjcB3Dlyhv4oebzXwe2yGG+GzLaY7hU=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "r2ghidra";
+  version = "6.1.8";
+
+  src = fetchFromGitHub {
+    owner = "radareorg";
+    repo = "r2ghidra";
+    tag = finalAttrs.version;
+    hash = "sha256-f5iohbAUYG524KJqSvL3PQCFnLQc055Ta02G3CRSO9I=";
+  };
+
+  postUnpack = ''
+    rm -rf $sourceRoot/subprojects/ghidra-native
+    cp -r ${ghidra-native-src} $sourceRoot/subprojects/ghidra-native
+    chmod -R u+w $sourceRoot/subprojects/ghidra-native
+    cp $sourceRoot/subprojects/packagefiles/ghidra-native/meson.build \
+      $sourceRoot/subprojects/ghidra-native/meson.build
+    for p in $sourceRoot/subprojects/packagefiles/ghidra-native/patches/*.patch; do
+      patch -d $sourceRoot/subprojects/ghidra-native -p1 < "$p"
+    done
+    # Shadows libc++'s <version> header when meson adds the subproject root to
+    # the include search path.
+    rm -f $sourceRoot/subprojects/ghidra-native/version
+  '';
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail \
+        "res = run_command(['radare2','-HR2_LIBR_PLUGINS'], capture:true, check:false)
+    if res.returncode() == 0
+      r2_plugdir = res.stdout().strip()
+    else
+      prefix = get_option('prefix')
+      r2_plugdir = prefix + '/lib/radare2/plugins'
+    endif" \
+        "r2_plugdir = get_option('prefix') + '/lib/radare2/plugins'"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    radare2
+    zlib
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "rxml" true)
+  ];
+
+  meta = {
+    description = "Deep integration of Ghidra decompiler in radare2";
+    homepage = "https://github.com/radareorg/r2ghidra";
+    changelog = "https://github.com/radareorg/r2ghidra/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      lgpl3Only
+      asl20 # ghidra-native (decompiler core)
+    ];
+    maintainers = with lib.maintainers; [ theoparis ];
+    platforms = lib.platforms.unix;
+  };
+})
