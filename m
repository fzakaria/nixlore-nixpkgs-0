From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] npush: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:11 +0000
Message-ID: <455402.patch.b427fd4b3064@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/b427fd4b306494d05f90583a675ad9b186231e05
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npush/package.nix | 54 +++++++++++++++++++++++++++++++
 pkgs/by-name/np/npush/run.nix     | 32 ++++++++++++++++++
 pkgs/games/npush/default.nix      | 54 -------------------------------
 pkgs/games/npush/run.nix          | 32 ------------------
 pkgs/top-level/all-packages.nix   |  3 +-
 5 files changed, 87 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/np/npush/package.nix
 create mode 100644 pkgs/by-name/np/npush/run.nix
 delete mode 100644 pkgs/games/npush/default.nix
 delete mode 100644 pkgs/games/npush/run.nix

diff --git a/pkgs/by-name/np/npush/package.nix b/pkgs/by-name/np/npush/package.nix
new file mode 100644
index 000000000000..b8ef0bbe4ad9
--- /dev/null
+++ b/pkgs/by-name/np/npush/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "npush";
+  version = "0.7";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/npush/npush/${finalAttrs.version}/npush-${finalAttrs.version}.tgz";
+    hash = "sha256-8hbSsyeehzd4T3fUhDyebyI/oTHOHr3a8ArYAquivNk=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  dontConfigure = true;
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}c++"
+  ];
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/npush/levels $doc/share/doc/npush
+    cp npush $out/bin/
+    cp levels/* $out/share/npush/levels
+    cp CHANGES COPYING CREDITS index.html \
+       readme.txt screenshot1.png screenshot2.png $doc/share/doc/npush/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    homepage = "https://npush.sourceforge.net/";
+    description = "Sokoban-like game";
+    mainProgram = "npush";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/np/npush/run.nix b/pkgs/by-name/np/npush/run.nix
new file mode 100644
index 000000000000..0da93e880e38
--- /dev/null
+++ b/pkgs/by-name/np/npush/run.nix
@@ -0,0 +1,32 @@
+{
+  runtimeShell,
+  symlinkJoin,
+  writeShellScriptBin,
+  npush,
+}:
+
+let
+  runScript = writeShellScriptBin "run-npush" ''
+    set -euo pipefail
+    CWD=$(pwd)
+
+    if [ -d "./levels" ]; then
+      echo "Directory ./levels found; skipping levelset copy"
+    else
+      echo "Directory ./levels not found; copying the official levelset to the current directory"
+      mkdir -p ./levels
+      cp ${npush}/share/npush/levels/* levels/
+      chmod 644 levels/*
+    fi
+    echo "Now calling npush"
+    exec "${npush}/bin/npush"
+  '';
+in
+symlinkJoin {
+  name = "run-npush-${npush.version}";
+
+  paths = [
+    npush
+    runScript
+  ];
+}
diff --git a/pkgs/games/npush/default.nix b/pkgs/games/npush/default.nix
deleted file mode 100644
index 137f8d041165..000000000000
--- a/pkgs/games/npush/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ncurses,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "npush";
-  version = "0.7";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/npush/${pname}/${version}/${pname}-${version}.tgz";
-    hash = "sha256-8hbSsyeehzd4T3fUhDyebyI/oTHOHr3a8ArYAquivNk=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  buildInputs = [
-    ncurses
-  ];
-
-  dontConfigure = true;
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}c++"
-  ];
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/npush/levels $doc/share/doc/npush
-    cp npush $out/bin/
-    cp levels/* $out/share/npush/levels
-    cp CHANGES COPYING CREDITS index.html \
-       readme.txt screenshot1.png screenshot2.png $doc/share/doc/npush/
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    homepage = "https://npush.sourceforge.net/";
-    description = "Sokoban-like game";
-    mainProgram = "npush";
-    license = licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = with platforms; unix;
-  };
-}
diff --git a/pkgs/games/npush/run.nix b/pkgs/games/npush/run.nix
deleted file mode 100644
index 0da93e880e38..000000000000
--- a/pkgs/games/npush/run.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  runtimeShell,
-  symlinkJoin,
-  writeShellScriptBin,
-  npush,
-}:
-
-let
-  runScript = writeShellScriptBin "run-npush" ''
-    set -euo pipefail
-    CWD=$(pwd)
-
-    if [ -d "./levels" ]; then
-      echo "Directory ./levels found; skipping levelset copy"
-    else
-      echo "Directory ./levels not found; copying the official levelset to the current directory"
-      mkdir -p ./levels
-      cp ${npush}/share/npush/levels/* levels/
-      chmod 644 levels/*
-    fi
-    echo "Now calling npush"
-    exec "${npush}/bin/npush"
-  '';
-in
-symlinkJoin {
-  name = "run-npush-${npush.version}";
-
-  paths = [
-    npush
-    runScript
-  ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 044183deddec..f170b716b22e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13267,8 +13267,7 @@ with pkgs;
 
   blightmud-tts = callPackage ../games/blightmud { withTTS = true; };
 
-  npush = callPackage ../games/npush { };
-  run-npush = callPackage ../games/npush/run.nix { };
+  run-npush = callPackage ../by-name/np/npush/run.nix { };
 
   openloco = pkgsi686Linux.callPackage ../games/openloco { };
 
