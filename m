From: "Werner Kroneman" <werner@wernerkroneman.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: give Prism stable java paths
Date: Sun, 25 Oct 2026 10:30:26 +0000
Message-ID: <578739.patch.2c7713c7ee83@nixpkgs.nixlore.dev>
In-Reply-To: <578739@nixpkgs.nixlore.dev>
References: <578739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578739/commits/2c7713c7ee837a6794988f786a2bb43b4d09a10d
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prism saves the absolute path of each Java it detects. Those were store
paths, which stop existing once the system is updated and the old
generation is garbage collected, leaving instances pointing at a missing
java binary.

The wrapper now keeps a symlink per JDK under
$XDG_DATA_HOME/PrismLauncher/nix-jdks, repoints it on every launch, and
passes those paths in PRISMLAUNCHER_JAVA_PATHS. If the directory is not
writable it falls back to the store paths.

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Codex CLI (GPT-6.1-sol)
---
 pkgs/by-name/pr/prismlauncher/package.nix | 45 ++++++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 3a4f6442374e..ba884846c778 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -1,6 +1,7 @@
 {
   addDriverRunpath,
   alsa-lib,
+  coreutils,
   flite,
   gamemode,
   glfw3-minecraft,
@@ -21,6 +22,7 @@
   libxkbcommon,
   libxrandr,
   libxxf86vm,
+  makeShellWrapper,
   openal,
   pciutils,
   pipewire,
@@ -57,8 +59,46 @@ assert lib.assertMsg (
 
 let
   prismlauncher' = prismlauncher-unwrapped.override { inherit msaClientID; };
+
+  # Prism saves the path of each Java it detects, so give it links that outlive
+  # the store paths they point to. They are repointed on every launch. Entries
+  # without a derivation version to name a link after are passed through as-is.
+  jdkLinkName =
+    jdk:
+    let
+      major = builtins.match "([0-9]+).*" (lib.getVersion jdk);
+    in
+    if lib.isDerivation jdk && major != null then "${lib.getName jdk}-${lib.head major}" else null;
+
+  linkJdks = ''
+    jdkDir="''${XDG_DATA_HOME:-$HOME/.local/share}/PrismLauncher/nix-jdks"
+    ${coreutils}/bin/mkdir -p "$jdkDir" 2>/dev/null || true
+  ''
+  + lib.concatMapStrings (
+    jdk:
+    let
+      name = jdkLinkName jdk;
+    in
+    ''
+      jdk=${lib.escapeShellArg (toString jdk)}
+    ''
+    + lib.optionalString (name != null) ''
+      ${coreutils}/bin/ln -sfT "$jdk" "$jdkDir/${name}" 2>/dev/null && jdk="$jdkDir/${name}"
+    ''
+    + ''
+      PRISMLAUNCHER_JAVA_PATHS="$jdk/bin/java''${PRISMLAUNCHER_JAVA_PATHS:+:$PRISMLAUNCHER_JAVA_PATHS}"
+    ''
+  ) (lib.reverseList jdks)
+  + ''
+    export PRISMLAUNCHER_JAVA_PATHS
+    unset jdkDir jdk
+  '';
 in
 
+assert lib.assertMsg (lib.allUnique (
+  lib.remove null (map jdkLinkName jdks)
+)) "prismlauncher: each of jdks needs a distinct name and major version";
+
 symlinkJoin {
   pname = "prismlauncher";
   inherit (prismlauncher') version;
@@ -67,6 +107,7 @@ symlinkJoin {
 
   nativeBuildInputs = [
     kdePackages.wrapQtAppsHook
+    makeShellWrapper
     wrapGAppsHook3
   ];
 
@@ -82,6 +123,9 @@ symlinkJoin {
     gappsWrapperArgsHook
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
 
+    # --run needs the shell wrapper, hence makeShellWrapper
+    qtWrapperArgs+=(--run ${lib.escapeShellArg linkJdks})
+
     wrapQtAppsHook
   '';
 
@@ -128,7 +172,6 @@ symlinkJoin {
     in
     [
       "--set NIX_LAUNCHER_WRAPPER ${placeholder "out"}/bin/prismlauncher"
-      "--prefix PRISMLAUNCHER_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
