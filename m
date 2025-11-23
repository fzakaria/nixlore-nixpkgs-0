From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apulse: move to pkgs/by-name
Date: Sun, 23 Nov 2025 21:54:56 +0000
Message-ID: <464395.patch.ea96ca78927e@nixpkgs.nixlore.dev>
In-Reply-To: <464395@nixpkgs.nixlore.dev>
References: <464395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464395/commits/ea96ca78927e5948602bc9613f2d5b23fbfa1d43
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apulse/package.nix | 52 ++++++++++++++++++++++++++++++
 pkgs/misc/apulse/default.nix       | 52 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 52 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/ap/apulse/package.nix
 delete mode 100644 pkgs/misc/apulse/default.nix

diff --git a/pkgs/by-name/ap/apulse/package.nix b/pkgs/by-name/ap/apulse/package.nix
new file mode 100644
index 000000000000..ac2ab9763b6f
--- /dev/null
+++ b/pkgs/by-name/ap/apulse/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  cmake,
+  pkg-config,
+  glib,
+  tracingSupport ? true,
+  logToStderr ? true,
+}:
+
+let
+  oz = x: if x then "1" else "0";
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "apulse";
+  version = "0.1.14";
+
+  src = fetchFromGitHub {
+    owner = "i-rinat";
+    repo = "apulse";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SWvQvS9QBOevOSRpjY3XpyhzWoHAkXzkk8Mh4ovltNI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    glib
+  ];
+
+  cmakeFlags = [
+    "-DWITH_TRACE=${oz tracingSupport}"
+    "-DLOG_TO_STDERR=${oz logToStderr}"
+  ];
+
+  meta = {
+    description = "PulseAudio emulation for ALSA";
+    homepage = "https://github.com/i-rinat/apulse";
+    changelog = "https://github.com/i-rinat/apulse/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.jagajaga ];
+    mainProgram = "apulse";
+  };
+})
diff --git a/pkgs/misc/apulse/default.nix b/pkgs/misc/apulse/default.nix
deleted file mode 100644
index ac2ab9763b6f..000000000000
--- a/pkgs/misc/apulse/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  alsa-lib,
-  cmake,
-  pkg-config,
-  glib,
-  tracingSupport ? true,
-  logToStderr ? true,
-}:
-
-let
-  oz = x: if x then "1" else "0";
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "apulse";
-  version = "0.1.14";
-
-  src = fetchFromGitHub {
-    owner = "i-rinat";
-    repo = "apulse";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-SWvQvS9QBOevOSRpjY3XpyhzWoHAkXzkk8Mh4ovltNI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    alsa-lib
-    glib
-  ];
-
-  cmakeFlags = [
-    "-DWITH_TRACE=${oz tracingSupport}"
-    "-DLOG_TO_STDERR=${oz logToStderr}"
-  ];
-
-  meta = {
-    description = "PulseAudio emulation for ALSA";
-    homepage = "https://github.com/i-rinat/apulse";
-    changelog = "https://github.com/i-rinat/apulse/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.jagajaga ];
-    mainProgram = "apulse";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d6f79d95a0..0da1385b6946 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9412,8 +9412,6 @@ with pkgs;
     libOnly = true;
   };
 
-  apulse = callPackage ../misc/apulse { };
-
   libpressureaudio = callPackage ../misc/apulse/pressureaudio.nix { };
 
   tomcat-native = callPackage ../servers/http/tomcat/tomcat-native.nix { };
