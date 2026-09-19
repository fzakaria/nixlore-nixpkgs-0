From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xvfb-run: move to by-name
Date: Sat, 19 Sep 2026 05:59:32 +0000
Message-ID: <564794.patch.6f0527a2ca01@nixpkgs.nixlore.dev>
In-Reply-To: <564794@nixpkgs.nixlore.dev>
References: <564794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564794/commits/6f0527a2ca019509aebe5c2354092db593f132bd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xv/xvfb-run/package.nix | 91 ++++++++++++++++++++++++++++
 pkgs/by-name/xv/xvfb-run/update.sh   | 21 +++++++
 pkgs/tools/misc/xvfb-run/default.nix | 87 --------------------------
 pkgs/tools/misc/xvfb-run/update.sh   | 21 -------
 pkgs/top-level/all-packages.nix      |  4 --
 5 files changed, 112 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/xv/xvfb-run/package.nix
 create mode 100755 pkgs/by-name/xv/xvfb-run/update.sh
 delete mode 100644 pkgs/tools/misc/xvfb-run/default.nix
 delete mode 100755 pkgs/tools/misc/xvfb-run/update.sh

diff --git a/pkgs/by-name/xv/xvfb-run/package.nix b/pkgs/by-name/xv/xvfb-run/package.nix
new file mode 100644
index 000000000000..6743ee4b1fa4
--- /dev/null
+++ b/pkgs/by-name/xv/xvfb-run/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  xvfb,
+  getopt,
+  xauth,
+  util-linux,
+  which,
+  texFunctions,
+  gawk,
+  coreutils,
+  installShellFiles,
+  xterm,
+  bashNonInteractive,
+}:
+
+let
+  fontsConf = texFunctions.fontsConf;
+in
+stdenvNoCC.mkDerivation {
+  pname = "xvfb-run";
+  version = "1+g87f6705";
+
+  src = fetchFromGitHub {
+    owner = "archlinux";
+    repo = "svntogit-packages";
+    rev = "87f67054c49b32511893acd22be94c47ecd44b4a";
+    sha256 = "sha256-KEg92RYgJd7naHFDKbdXEy075bt6NLcmX8VhQROHVPs=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  buildInputs = [
+    bashNonInteractive
+  ];
+
+  strictDeps = true;
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/trunk/xvfb-run $out/bin/xvfb-run
+    installManPage $src/trunk/xvfb-run.1
+
+    chmod a+x $out/bin/xvfb-run
+    patchShebangs $out/bin/xvfb-run
+    wrapProgram $out/bin/xvfb-run \
+      --set-default FONTCONFIG_FILE "${fontsConf}" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          getopt
+          xvfb
+          xauth
+          which
+          util-linux
+          gawk
+          coreutils
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    (
+      unset PATH
+      echo "running xterm with xvfb-run"
+      $out/bin/xvfb-run ${lib.getBin xterm}/bin/xterm -e true
+    )
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Convenience script to run a virtualized X-Server";
+    homepage = "https://github.com/archlinux/svntogit-packages";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.artturin ];
+    mainProgram = "xvfb-run";
+  };
+}
diff --git a/pkgs/by-name/xv/xvfb-run/update.sh b/pkgs/by-name/xv/xvfb-run/update.sh
new file mode 100755
index 000000000000..11b6449495e7
--- /dev/null
+++ b/pkgs/by-name/xv/xvfb-run/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused nix-prefetch jq common-updater-scripts
+# shellcheck shell=bash
+
+set -e
+
+info=$(nix-prefetch-git --quiet --url "https://github.com/archlinux/svntogit-packages" --rev "refs/heads/packages/xorg-server")
+
+rev=$(jq -r '.rev' <<< "$info")
+sha256=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$(jq -r '.sha256' <<< "$info")")
+dir=$(jq -r '.path' <<< "$info")
+
+newXvfbsha=$(sha256sum "$dir/trunk/xvfb-run")
+oldXvfbsha=$(sha256sum "$(nix build --quiet ".#xvfb-run.src" --json --no-link | jq -r '.[].outputs.out')/trunk/xvfb-run")
+
+if [[ "$newXvfbsha" != "$oldXvfbsha" ]]; then
+    (
+        cd "$(git rev-parse --show-toplevel)"
+        update-source-version xvfb-run "1+g${rev:0:7}" "$sha256" --rev="$rev"
+    )
+fi
diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
deleted file mode 100644
index e99fdb3e5dc2..000000000000
--- a/pkgs/tools/misc/xvfb-run/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  makeWrapper,
-  xvfb,
-  getopt,
-  xauth,
-  util-linux,
-  which,
-  fontsConf,
-  gawk,
-  coreutils,
-  installShellFiles,
-  xterm,
-  bashNonInteractive,
-}:
-stdenvNoCC.mkDerivation {
-  pname = "xvfb-run";
-  version = "1+g87f6705";
-
-  src = fetchFromGitHub {
-    owner = "archlinux";
-    repo = "svntogit-packages";
-    rev = "87f67054c49b32511893acd22be94c47ecd44b4a";
-    sha256 = "sha256-KEg92RYgJd7naHFDKbdXEy075bt6NLcmX8VhQROHVPs=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ];
-
-  buildInputs = [
-    bashNonInteractive
-  ];
-
-  strictDeps = true;
-
-  dontUnpack = true;
-  dontBuild = true;
-  dontConfigure = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp $src/trunk/xvfb-run $out/bin/xvfb-run
-    installManPage $src/trunk/xvfb-run.1
-
-    chmod a+x $out/bin/xvfb-run
-    patchShebangs $out/bin/xvfb-run
-    wrapProgram $out/bin/xvfb-run \
-      --set-default FONTCONFIG_FILE "${fontsConf}" \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          getopt
-          xvfb
-          xauth
-          which
-          util-linux
-          gawk
-          coreutils
-        ]
-      }
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    (
-      unset PATH
-      echo "running xterm with xvfb-run"
-      $out/bin/xvfb-run ${lib.getBin xterm}/bin/xterm -e true
-    )
-  '';
-
-  passthru = {
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    description = "Convenience script to run a virtualized X-Server";
-    homepage = "https://github.com/archlinux/svntogit-packages";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.artturin ];
-    mainProgram = "xvfb-run";
-  };
-}
diff --git a/pkgs/tools/misc/xvfb-run/update.sh b/pkgs/tools/misc/xvfb-run/update.sh
deleted file mode 100755
index 11b6449495e7..000000000000
--- a/pkgs/tools/misc/xvfb-run/update.sh
+++ /dev/null
@@ -1,21 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nix-prefetch jq common-updater-scripts
-# shellcheck shell=bash
-
-set -e
-
-info=$(nix-prefetch-git --quiet --url "https://github.com/archlinux/svntogit-packages" --rev "refs/heads/packages/xorg-server")
-
-rev=$(jq -r '.rev' <<< "$info")
-sha256=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$(jq -r '.sha256' <<< "$info")")
-dir=$(jq -r '.path' <<< "$info")
-
-newXvfbsha=$(sha256sum "$dir/trunk/xvfb-run")
-oldXvfbsha=$(sha256sum "$(nix build --quiet ".#xvfb-run.src" --json --no-link | jq -r '.[].outputs.out')/trunk/xvfb-run")
-
-if [[ "$newXvfbsha" != "$oldXvfbsha" ]]; then
-    (
-        cd "$(git rev-parse --show-toplevel)"
-        update-source-version xvfb-run "1+g${rev:0:7}" "$sha256" --rev="$rev"
-    )
-fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7822c324636a..d2a937bb19f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3016,10 +3016,6 @@ with pkgs;
 
   xorriso = libisoburn;
 
-  xvfb-run = callPackage ../tools/misc/xvfb-run {
-    inherit (texFunctions) fontsConf;
-  };
-
   yapf = with python3Packages; toPythonApplication yapf;
 
   yarn-berry_4 = yarn-berry.override { berryVersion = 4; };
