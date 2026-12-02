From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-aitum-multistream: modernise
Date: Wed, 02 Dec 2026 11:03:58 +0000
Message-ID: <596554.patch.d6be43ac4664@nixpkgs.nixlore.dev>
In-Reply-To: <596554@nixpkgs.nixlore.dev>
References: <596554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596554/commits/d6be43ac4664925e95ad67569b7f86a6d29e2687
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-aitum-multistream.nix         | 42 ----------------
 .../plugins/obs-aitum-multistream/package.nix | 49 +++++++++++++++++++
 2 files changed, 49 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
deleted file mode 100644
index 4536076e01bb..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  curl,
-  obs-studio,
-  qt6,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-aitum-multistream";
-  version = "1.0.10";
-
-  src = fetchFromGitHub {
-    owner = "Aitum";
-    repo = "obs-aitum-multistream";
-    tag = version;
-    hash = "sha256-XCJNjfHn2q1GSFi/7ENwuNvwvRPNh0lU2O2v2fbuiDs=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    curl
-    obs-studio
-    qt6.qtbase
-  ];
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    # Prevent deprecation warnings from failing the build
-    (lib.cmakeOptionType "string" "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")
-  ];
-
-  meta = {
-    description = "Plugin to stream everywhere from a single instance of OBS";
-    homepage = "https://github.com/Aitum/obs-aitum-multistream";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
new file mode 100644
index 000000000000..06308dc42e42
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-aitum-multistream";
+  version = "1.0.10";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Aitum";
+    repo = "obs-aitum-multistream";
+    tag = finalAttrs.version;
+    hash = "sha256-XCJNjfHn2q1GSFi/7ENwuNvwvRPNh0lU2O2v2fbuiDs=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    curl
+    obs-studio
+    qt6.qtbase
+  ];
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    # Prevent deprecation warnings from failing the build
+    (lib.cmakeOptionType "string" "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin to stream everywhere from a single instance of OBS";
+    homepage = "https://github.com/Aitum/obs-aitum-multistream";
+    maintainers = with lib.maintainers; [ flexiondotorg ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
