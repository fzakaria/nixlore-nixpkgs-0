From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] opencode: incorporate upstream changes and simplify build
Date: Sat, 14 Feb 2026 11:48:35 +0000
Message-ID: <490360.patch.a875c015eed4@nixpkgs.nixlore.dev>
In-Reply-To: <490360@nixpkgs.nixlore.dev>
References: <490360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490360/commits/a875c015eed4d363f6d73dcf00a63c6211484914
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unnecessary build customizations that are no longer required:
- Drop patch removing special build targets (fixed upstream)
- Remove preBuild hook (builds successfully without it)
- Remove fzf PATH addition (no longer needed)

Add sysctl to nativeBuildInputs on Darwin to properly detect Rosetta 2
execution environment.

Enable zsh completions by tricking yargs into generating them.

(cherry picked from commit 75473fb2dfb4e10e4dbf117afcc3278c80a4333d)
---
 pkgs/by-name/op/opencode/package.nix          |  32 ++----
 ...ve-special-and-windows-build-targets.patch | 100 ------------------
 2 files changed, 11 insertions(+), 121 deletions(-)
 delete mode 100644 pkgs/by-name/op/opencode/remove-special-and-windows-build-targets.patch

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 75b0f26c0230..ef966abafd9d 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -3,11 +3,11 @@
   stdenvNoCC,
   bun,
   fetchFromGitHub,
-  fzf,
   makeBinaryWrapper,
   models-dev,
   nix-update-script,
   ripgrep,
+  sysctl,
   installShellFiles,
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -81,11 +81,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  patches = [
-    # NOTE: Remove special and windows build targes
-    ./remove-special-and-windows-build-targets.patch
-  ];
-
   postPatch = ''
     # NOTE: Relax Bun version check to be a warning instead of an error
     substituteInPlace packages/script/src/index.ts \
@@ -105,16 +100,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   env.OPENCODE_VERSION = finalAttrs.version;
   env.OPENCODE_CHANNEL = "stable";
 
-  preBuild = ''
-    chmod -R u+w ./packages/opencode/node_modules
-    pushd ./packages/opencode/node_modules/@opentui/
-      for pkg in ../../../../node_modules/.bun/@opentui+core-*; do
-        linkName=$(basename "$pkg" | sed 's/@.*+\(.*\)@.*/\1/')
-        ln -sf "$pkg/node_modules/@opentui/$linkName" "$linkName"
-      done
-    popd
-  '';
-
   buildPhase = ''
     runHook preBuild
 
@@ -136,16 +121,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
     installShellCompletion --cmd opencode \
-      --bash <($out/bin/opencode completion)
+      --bash <($out/bin/opencode completion) \
+      --zsh <(SHELL=/bin/zsh $out/bin/opencode completion)
   '';
 
   postFixup = ''
     wrapProgram $out/bin/opencode \
      --prefix PATH : ${
-       lib.makeBinPath [
-         fzf
-         ripgrep
-       ]
+       lib.makeBinPath (
+         [
+           ripgrep
+         ]
+         ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+           sysctl
+         ]
+       )
      }
   '';
 
diff --git a/pkgs/by-name/op/opencode/remove-special-and-windows-build-targets.patch b/pkgs/by-name/op/opencode/remove-special-and-windows-build-targets.patch
deleted file mode 100644
index 50f5601f334a..000000000000
--- a/pkgs/by-name/op/opencode/remove-special-and-windows-build-targets.patch
+++ /dev/null
@@ -1,100 +0,0 @@
-From 4d0a82e8f3cf8bf011e2592677db4aa31b6b290b Mon Sep 17 00:00:00 2001
-From: Thierry Delafontaine <delafthi@pm.me>
-Date: Sun, 4 Jan 2026 20:55:49 +0100
-Subject: [PATCH]  Remove special and windows build targets
-
----
- packages/opencode/script/build.ts | 70 +++++++++++++++----------------
- 1 file changed, 35 insertions(+), 35 deletions(-)
-
-diff --git a/packages/opencode/script/build.ts b/packages/opencode/script/build.ts
-index f51cb2924..ee3c0e863 100755
---- a/packages/opencode/script/build.ts
-+++ b/packages/opencode/script/build.ts
-@@ -33,27 +33,27 @@ const allTargets: {
-     os: "linux",
-     arch: "x64",
-   },
--  {
--    os: "linux",
--    arch: "x64",
--    avx2: false,
--  },
--  {
--    os: "linux",
--    arch: "arm64",
--    abi: "musl",
--  },
--  {
--    os: "linux",
--    arch: "x64",
--    abi: "musl",
--  },
--  {
--    os: "linux",
--    arch: "x64",
--    abi: "musl",
--    avx2: false,
--  },
-+  // {
-+  //   os: "linux",
-+  //   arch: "x64",
-+  //   avx2: false,
-+  // },
-+  // {
-+  //   os: "linux",
-+  //   arch: "arm64",
-+  //   abi: "musl",
-+  // },
-+  // {
-+  //   os: "linux",
-+  //   arch: "x64",
-+  //   abi: "musl",
-+  // },
-+  // {
-+  //   os: "linux",
-+  //   arch: "x64",
-+  //   abi: "musl",
-+  //   avx2: false,
-+  // },
-   {
-     os: "darwin",
-     arch: "arm64",
-@@ -62,20 +62,20 @@ const allTargets: {
-     os: "darwin",
-     arch: "x64",
-   },
--  {
--    os: "darwin",
--    arch: "x64",
--    avx2: false,
--  },
--  {
--    os: "win32",
--    arch: "x64",
--  },
--  {
--    os: "win32",
--    arch: "x64",
--    avx2: false,
--  },
-+  // {
-+  //   os: "darwin",
-+  //   arch: "x64",
-+  //   avx2: false,
-+  // },
-+  // {
-+  //   os: "win32",
-+  //   arch: "x64",
-+  // },
-+  // {
-+  //   os: "win32",
-+  //   arch: "x64",
-+  //   avx2: false,
-+  // },
- ]
- 
- const targets = singleFlag
--- 
-2.52.0
-
