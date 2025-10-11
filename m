From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gl-gsync-demo: move to by-name, modernize
Date: Sat, 11 Oct 2025 13:06:37 +0000
Message-ID: <450992.patch.6d015ef7f230@nixpkgs.nixlore.dev>
In-Reply-To: <450992@nixpkgs.nixlore.dev>
References: <450992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450992/commits/6d015ef7f230d3e74f0f11ff32fc053366137e8a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gl-gsync-demo/package.nix | 58 +++++++++++++++++++++++
 pkgs/games/gl-gsync-demo/default.nix      | 54 ---------------------
 pkgs/top-level/all-packages.nix           |  4 --
 3 files changed, 58 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/gl/gl-gsync-demo/package.nix
 delete mode 100644 pkgs/games/gl-gsync-demo/default.nix

diff --git a/pkgs/by-name/gl/gl-gsync-demo/package.nix b/pkgs/by-name/gl/gl-gsync-demo/package.nix
new file mode 100644
index 000000000000..b8ce7e582627
--- /dev/null
+++ b/pkgs/by-name/gl/gl-gsync-demo/package.nix
@@ -0,0 +1,58 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  libX11,
+  libglut,
+  glew,
+  libXext,
+  linuxPackages,
+  lib,
+}:
+
+let
+  inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
+in
+
+stdenv.mkDerivation {
+  pname = "gl-gsync-demo";
+  version = "unstable-2020-12-27";
+
+  src = fetchFromGitHub {
+    owner = "dahenry";
+    repo = "gl-gsync-demo";
+    rev = "4fd963a8ad880dc2d846394c8c80b2091a119591";
+    hash = "sha256-DdUVZT1q5dh6lUSZfppEgmYZhYTZhA0QjMmmpm/V1sY=";
+  };
+
+  buildInputs = [
+    libX11
+    libglut
+    glew
+    libXNVCtrl
+    libXext
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D gl-gsync-demo -t $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ atemu ];
+    description = "Very basic OpenGL demo for testing NVIDIA's G-SYNC technology on Linux";
+    mainProgram = "gl-gsync-demo";
+    longDescription = ''
+      The demo simply draws a vertical bar moving across the screen at constant speed, but deliberately rendered at a variable frame rate.
+
+      The min and max frame rates can be manually changed at runtime, by step of 10 fps and with a min of 10 fps.
+
+      The demo also allows to toggle V-Sync on/off.
+    '';
+    homepage = "https://github.com/dahenry/gl-gsync-demo";
+  };
+}
diff --git a/pkgs/games/gl-gsync-demo/default.nix b/pkgs/games/gl-gsync-demo/default.nix
deleted file mode 100644
index fcfb9fb53144..000000000000
--- a/pkgs/games/gl-gsync-demo/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  libX11,
-  libglut,
-  glew,
-  libXNVCtrl,
-  libXext,
-  lib,
-}:
-
-stdenv.mkDerivation {
-  pname = "gl-gsync-demo";
-  version = "unstable-2020-12-27";
-
-  src = fetchFromGitHub {
-    owner = "dahenry";
-    repo = "gl-gsync-demo";
-    rev = "4fd963a8ad880dc2d846394c8c80b2091a119591";
-    sha256 = "1innsmpsd9n9ih80v16rhj2ijrl28jd7x6a4jmxdirba7mjibm8d";
-  };
-
-  buildInputs = [
-    libX11
-    libglut
-    glew
-    libXNVCtrl
-    libXext
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D gl-gsync-demo -t $out/bin/
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    license = with licenses; mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ atemu ];
-    description = "Very basic OpenGL demo for testing NVIDIA's G-SYNC technology on Linux";
-    mainProgram = "gl-gsync-demo";
-    longDescription = ''
-      The demo simply draws a vertical bar moving across the screen at constant speed, but deliberately rendered at a variable frame rate.
-
-      The min and max frame rates can be manually changed at runtime, by step of 10 fps and with a min of 10 fps.
-
-      The demo also allows to toggle V-Sync on/off.
-    '';
-    homepage = "https://github.com/dahenry/gl-gsync-demo";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e61510636ce..28b150cc3d05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13193,10 +13193,6 @@ with pkgs;
 
   freeciv_gtk = freeciv;
 
-  gl-gsync-demo = callPackage ../games/gl-gsync-demo {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
-  };
-
   gscrabble = python3Packages.callPackage ../games/gscrabble { };
 
   qtads = qt5.callPackage ../games/qtads { };
