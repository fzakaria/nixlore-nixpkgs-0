From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] aitrack: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:11:57 +0000
Message-ID: <456661.patch.3e5c72a676d3@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/3e5c72a676d3131b5f9b43409012222170d00af6
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/aitrack/default.nix | 54 ----------------------
 pkgs/by-name/ai/aitrack/package.nix        | 52 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 52 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/applications/misc/aitrack/default.nix
 create mode 100644 pkgs/by-name/ai/aitrack/package.nix

diff --git a/pkgs/applications/misc/aitrack/default.nix b/pkgs/applications/misc/aitrack/default.nix
deleted file mode 100644
index 7fa8e8e9d610..000000000000
--- a/pkgs/applications/misc/aitrack/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  qmake,
-  wrapQtAppsHook,
-  opencv,
-  spdlog,
-  onnxruntime,
-  qtx11extras,
-}:
-stdenv.mkDerivation {
-  pname = "aitrack";
-  version = "0.6.5";
-
-  src = fetchFromGitHub {
-    owner = "mdk97";
-    repo = "aitrack-linux";
-    rev = "00bcca9b685abf3a19e4eab653198ca2b1895ae4";
-    sha256 = "sha256-pPvYVLUPYdjtJKdxqZI+JN7OZ4xw9gZ3baYTnJUSTGE=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    opencv
-    spdlog
-    qtx11extras
-    onnxruntime
-  ];
-
-  postPatch = ''
-    substituteInPlace Client/src/Main.cpp \
-      --replace "/usr/share/" "$out/share/"
-  '';
-
-  postInstall = ''
-    install -Dt $out/bin aitrack
-    install -Dt $out/share/aitrack/models models/*
-  '';
-
-  meta = with lib; {
-    description = "6DoF Head tracking software";
-    mainProgram = "aitrack";
-    maintainers = with maintainers; [ ck3d ];
-    platforms = platforms.linux;
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/by-name/ai/aitrack/package.nix b/pkgs/by-name/ai/aitrack/package.nix
new file mode 100644
index 000000000000..75543c9ffa9f
--- /dev/null
+++ b/pkgs/by-name/ai/aitrack/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  opencv,
+  spdlog,
+  onnxruntime,
+  libsForQt5,
+}:
+stdenv.mkDerivation {
+  pname = "aitrack";
+  version = "0.6.5";
+
+  src = fetchFromGitHub {
+    owner = "mdk97";
+    repo = "aitrack-linux";
+    rev = "00bcca9b685abf3a19e4eab653198ca2b1895ae4";
+    sha256 = "sha256-pPvYVLUPYdjtJKdxqZI+JN7OZ4xw9gZ3baYTnJUSTGE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    opencv
+    spdlog
+    libsForQt5.qtx11extras
+    onnxruntime
+  ];
+
+  postPatch = ''
+    substituteInPlace Client/src/Main.cpp \
+      --replace "/usr/share/" "$out/share/"
+  '';
+
+  postInstall = ''
+    install -Dt $out/bin aitrack
+    install -Dt $out/share/aitrack/models models/*
+  '';
+
+  meta = with lib; {
+    description = "6DoF Head tracking software";
+    mainProgram = "aitrack";
+    maintainers = with maintainers; [ ck3d ];
+    platforms = platforms.linux;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e163d061a653..636f1331465a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14631,8 +14631,6 @@ with pkgs;
 
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
 
-  aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
-
   tidal-dl = python3Packages.callPackage ../tools/audio/tidal-dl { };
 
   duden = python3Packages.toPythonApplication python3Packages.duden;
