From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {johnny-reborn,johnny-reborn-engine}: move to by-name
Date: Sat, 30 May 2026 16:13:24 +0000
Message-ID: <526019.patch.8565b465d0a6@nixpkgs.nixlore.dev>
In-Reply-To: <526019@nixpkgs.nixlore.dev>
References: <526019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526019/commits/8565b465d0a6eab8f2a6fabcee46d9af7f1c51fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b223c0f6d11cd3b990d90688627f02a6df6dfde)
---
 .../misc/johnny-reborn/default.nix            | 38 -----------
 .../misc/johnny-reborn/with-data.nix          | 64 -------------------
 .../jo/johnny-reborn-engine/package.nix       | 38 +++++++++++
 pkgs/by-name/jo/johnny-reborn/package.nix     | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 102 insertions(+), 106 deletions(-)
 delete mode 100644 pkgs/applications/misc/johnny-reborn/default.nix
 delete mode 100644 pkgs/applications/misc/johnny-reborn/with-data.nix
 create mode 100644 pkgs/by-name/jo/johnny-reborn-engine/package.nix
 create mode 100644 pkgs/by-name/jo/johnny-reborn/package.nix

diff --git a/pkgs/applications/misc/johnny-reborn/default.nix b/pkgs/applications/misc/johnny-reborn/default.nix
deleted file mode 100644
index 7b3630654933..000000000000
--- a/pkgs/applications/misc/johnny-reborn/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  SDL2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "johnny-reborn-engine";
-  version = "0.45";
-
-  src = fetchFromGitHub {
-    owner = "xesf";
-    repo = "jc_reborn";
-    rev = "v${version}";
-    hash = "sha256-PDh2RKdvm4LkDKi963CB5RiraWcS3FED6ug8T1J65GM=";
-  };
-
-  buildInputs = [ SDL2 ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp jc_reborn $out/bin/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Open-source engine for the classic \"Johnny Castaway\" screensaver (engine only)";
-    homepage = "https://github.com/xesf/jc_reborn";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ pedrohlc ];
-    mainProgram = "jc_reborn";
-    inherit (SDL2.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/misc/johnny-reborn/with-data.nix b/pkgs/applications/misc/johnny-reborn/with-data.nix
deleted file mode 100644
index a316dae27f86..000000000000
--- a/pkgs/applications/misc/johnny-reborn/with-data.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  fetchzip,
-  johnny-reborn-engine,
-  makeWrapper,
-}:
-
-let
-  sounds = fetchFromGitHub {
-    owner = "nivs1978";
-    repo = "Johnny-Castaway-Open-Source";
-    rev = "be6afefd43a3334acc66fc9d777c162c8bfb9558";
-    hash = "sha256-rtZVCn4KbEBVwaSQ4HZhMoDEI5Q9IPj9SZywgAx0MPY=";
-  };
-
-  resources = fetchzip {
-    name = "scrantic-source";
-    url = "https://archive.org/download/johnny-castaway-screensaver/scrantic-run.zip";
-    hash = "sha256-Q9chCYReOQEmkTyIkYo+D+OXYUqxPNOOEEmiFh8yaw4=";
-    stripRoot = false;
-  };
-in
-
-stdenvNoCC.mkDerivation {
-  pname = "johnny-reborn";
-  inherit (johnny-reborn-engine) version;
-
-  srcs = [
-    sounds
-    resources
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  sourceRoot = sounds.name;
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/jc_reborn/data
-    cp -t $out/share/jc_reborn/data/ \
-      ../scrantic-source/RESOURCE.* \
-      JCOS/Resources/sound*.wav
-
-    makeWrapper \
-      ${johnny-reborn-engine}/bin/jc_reborn \
-      $out/bin/jc_reborn \
-      --chdir $out/share/jc_reborn
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Open-source engine for the classic \"Johnny Castaway\" screensaver (ready to use, with resources)";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ pedrohlc ];
-    inherit (johnny-reborn-engine.meta) homepage platforms mainProgram;
-  };
-}
diff --git a/pkgs/by-name/jo/johnny-reborn-engine/package.nix b/pkgs/by-name/jo/johnny-reborn-engine/package.nix
new file mode 100644
index 000000000000..7b3630654933
--- /dev/null
+++ b/pkgs/by-name/jo/johnny-reborn-engine/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "johnny-reborn-engine";
+  version = "0.45";
+
+  src = fetchFromGitHub {
+    owner = "xesf";
+    repo = "jc_reborn";
+    rev = "v${version}";
+    hash = "sha256-PDh2RKdvm4LkDKi963CB5RiraWcS3FED6ug8T1J65GM=";
+  };
+
+  buildInputs = [ SDL2 ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp jc_reborn $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open-source engine for the classic \"Johnny Castaway\" screensaver (engine only)";
+    homepage = "https://github.com/xesf/jc_reborn";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pedrohlc ];
+    mainProgram = "jc_reborn";
+    inherit (SDL2.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/jo/johnny-reborn/package.nix b/pkgs/by-name/jo/johnny-reborn/package.nix
new file mode 100644
index 000000000000..a316dae27f86
--- /dev/null
+++ b/pkgs/by-name/jo/johnny-reborn/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchzip,
+  johnny-reborn-engine,
+  makeWrapper,
+}:
+
+let
+  sounds = fetchFromGitHub {
+    owner = "nivs1978";
+    repo = "Johnny-Castaway-Open-Source";
+    rev = "be6afefd43a3334acc66fc9d777c162c8bfb9558";
+    hash = "sha256-rtZVCn4KbEBVwaSQ4HZhMoDEI5Q9IPj9SZywgAx0MPY=";
+  };
+
+  resources = fetchzip {
+    name = "scrantic-source";
+    url = "https://archive.org/download/johnny-castaway-screensaver/scrantic-run.zip";
+    hash = "sha256-Q9chCYReOQEmkTyIkYo+D+OXYUqxPNOOEEmiFh8yaw4=";
+    stripRoot = false;
+  };
+in
+
+stdenvNoCC.mkDerivation {
+  pname = "johnny-reborn";
+  inherit (johnny-reborn-engine) version;
+
+  srcs = [
+    sounds
+    resources
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  sourceRoot = sounds.name;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/jc_reborn/data
+    cp -t $out/share/jc_reborn/data/ \
+      ../scrantic-source/RESOURCE.* \
+      JCOS/Resources/sound*.wav
+
+    makeWrapper \
+      ${johnny-reborn-engine}/bin/jc_reborn \
+      $out/bin/jc_reborn \
+      --chdir $out/share/jc_reborn
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open-source engine for the classic \"Johnny Castaway\" screensaver (ready to use, with resources)";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ pedrohlc ];
+    inherit (johnny-reborn-engine.meta) homepage platforms mainProgram;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 488bfbc47945..9bd7152e51f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1325,10 +1325,6 @@ with pkgs;
     inherit lib udisks python3;
   };
 
-  johnny-reborn-engine = callPackage ../applications/misc/johnny-reborn { };
-
-  johnny-reborn = callPackage ../applications/misc/johnny-reborn/with-data.nix { };
-
   ### APPLICATIONS/TERMINAL-EMULATORS
 
   mlterm-wayland = mlterm.override {
