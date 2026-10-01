From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: use DT_RPATH for alsa-lib instead of LD_LIBRARY_PATH
Date: Thu, 01 Oct 2026 17:27:44 +0000
Message-ID: <569098.patch.b27c125a44fc@nixpkgs.nixlore.dev>
In-Reply-To: <569098@nixpkgs.nixlore.dev>
References: <569098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569098/commits/b27c125a44fc7875026183e59d89eca0ffe1a948
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LD_LIBRARY_PATH leaked into child processes and broke system binaries
loading libasound when glibc versions differ.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-authored-by: Mirko Lenz <mirko@mirkolenz.com>
---
 pkgs/by-name/cl/claude-code/package.nix       | 22 +++++++++++++++----
 .../patchelf-update-dt-verdef.patch           | 14 ++++++++++++
 2 files changed, 32 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/cl/claude-code/patchelf-update-dt-verdef.patch

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 8b7534558b70..c457c189d09d 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -8,6 +8,7 @@
   fetchurl,
   makeBinaryWrapper,
   autoPatchelfHook,
+  buildPackages,
   alsa-lib,
   procps,
   ripgrep,
@@ -23,6 +24,10 @@ let
   baseUrl = "https://downloads.claude.ai/claude-code-releases";
   platformKey = "${stdenv.hostPlatform.node.platform}-${stdenv.hostPlatform.node.arch}";
   platformManifestEntry = manifest.platforms.${platformKey};
+  # Drop the patch once nixpkgs' patchelf includes NixOS/patchelf#665
+  patchelf = buildPackages.patchelf.overrideAttrs (old: {
+    patches = (old.patches or [ ]) ++ [ ./patchelf-update-dt-verdef.patch ];
+  });
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "claude-code";
@@ -43,7 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
     zstd
   ]
-  ++ lib.optionals stdenv.hostPlatform.isElf [ autoPatchelfHook ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+    patchelf
+  ];
+
+  # DT_RPATH, not DT_RUNPATH: only DT_RPATH also serves the dlopen'd
+  # audio-capture.node, which needs libasound for voice mode
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+  patchelfFlags = [ "--force-rpath" ];
 
   strictDeps = true;
 
@@ -59,9 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
       --set-default FORCE_AUTOUPDATE_PLUGINS 1 \
       --set DISABLE_INSTALLATION_CHECKS 1 \
       --set USE_BUILTIN_RIPGREP 0 \
-      ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ alsa-lib ]} \
-      ''}--prefix PATH : ${
+      --prefix PATH : ${
         lib.makeBinPath (
           [
             # claude-code uses [node-tree-kill](https://github.com/pkrumins/node-tree-kill) which requires procps's pgrep(darwin) or ps(linux)
@@ -87,6 +98,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   versionCheckKeepEnvironment = [ "HOME" ];
   versionCheckProgramArg = "--version";
+  postInstallCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
+    readelf -dW $out/bin/.claude-wrapped | grep '(RPATH).*${lib.getLib alsa-lib}/lib' >/dev/null
+  '';
 
   passthru.updateScript = ./update.sh;
 
diff --git a/pkgs/by-name/cl/claude-code/patchelf-update-dt-verdef.patch b/pkgs/by-name/cl/claude-code/patchelf-update-dt-verdef.patch
new file mode 100644
index 000000000000..be3d7460084d
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code/patchelf-update-dt-verdef.patch
@@ -0,0 +1,14 @@
+Backport of the unmerged https://github.com/NixOS/patchelf/pull/665 (src/ only)
+to 0.15.2; drop once nixpkgs' patchelf includes it.
+
+--- a/src/patchelf.cc
++++ b/src/patchelf.cc
+@@ -1031,6 +1031,8 @@
+             }
+             else if (d_tag == DT_VERNEED)
+                 dyn->d_un.d_ptr = findSectionHeader(".gnu.version_r").sh_addr;
++            else if (d_tag == DT_VERDEF)
++                dyn->d_un.d_ptr = findSectionHeader(".gnu.version_d").sh_addr;
+             else if (d_tag == DT_VERSYM)
+                 dyn->d_un.d_ptr = findSectionHeader(".gnu.version").sh_addr;
+             else if (d_tag == DT_MIPS_RLD_MAP_REL) {
