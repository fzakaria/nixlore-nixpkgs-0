From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fltrdr: migrate to finalAttrs, use tag and SRI hash, add strictDeps and structuredAttrs
Date: Tue, 09 Jun 2026 18:54:30 +0000
Message-ID: <530040.patch.c77b284a0eb5@nixpkgs.nixlore.dev>
In-Reply-To: <530040@nixpkgs.nixlore.dev>
References: <530040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530040/commits/c77b284a0eb5745b95924d6b962f8952fac2ee21
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5

fltrdr: migrate to by-name

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/fl/fltrdr/package.nix | 58 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/fltrdr/default.nix | 51 --------------------------
 pkgs/top-level/all-packages.nix    |  4 ---
 3 files changed, 58 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/fl/fltrdr/package.nix
 delete mode 100644 pkgs/tools/misc/fltrdr/default.nix

diff --git a/pkgs/by-name/fl/fltrdr/package.nix b/pkgs/by-name/fl/fltrdr/package.nix
new file mode 100644
index 000000000000..7716f364b0fa
--- /dev/null
+++ b/pkgs/by-name/fl/fltrdr/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  icu63,
+  openssl,
+}:
+
+let
+  icu = icu63;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fltrdr";
+  version = "0.3.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    repo = "fltrdr";
+    owner = "octobanana";
+    tag = finalAttrs.version;
+    hash = "sha256-UpunS1PvcJTd1jzWFhBzKZ8z0fj+xfeDaO2yj/eJ7O4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    icu
+    openssl
+  ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    sed -i '/stdc++fs/d' CMakeLists.txt
+  '';
+
+  meta = {
+    homepage = "https://octobanana.com/software/fltrdr";
+    description = "TUI text reader for the terminal";
+
+    longDescription = ''
+      Fltrdr, or flat-reader, is an interactive text reader for the terminal. It
+      is flat in the sense that the reader is word-based. It creates a
+      horizontal stream of words, ignoring all newline characters and reducing
+      extra whitespace. Its purpose is to facilitate reading, scanning, and
+      searching text. The program has a play mode that moves the reader forward
+      one word at a time, along with a configurable words per minute (WPM),
+      setting.
+    '';
+
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.matthiasbeyer ];
+    mainProgram = "fltrdr";
+  };
+})
diff --git a/pkgs/tools/misc/fltrdr/default.nix b/pkgs/tools/misc/fltrdr/default.nix
deleted file mode 100644
index 1f5884f4fed8..000000000000
--- a/pkgs/tools/misc/fltrdr/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  icu,
-  openssl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fltrdr";
-  version = "0.3.1";
-
-  src = fetchFromGitHub {
-    repo = "fltrdr";
-    owner = "octobanana";
-    rev = version;
-    sha256 = "1vpci7vqzcpdd21zgigyz38k77r9fc81dmiwsvfr8w7gad5sg6sj";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    icu
-    openssl
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    sed -i '/stdc++fs/d' CMakeLists.txt
-  '';
-
-  meta = {
-    homepage = "https://octobanana.com/software/fltrdr";
-    description = "TUI text reader for the terminal";
-
-    longDescription = ''
-      Fltrdr, or flat-reader, is an interactive text reader for the terminal. It
-      is flat in the sense that the reader is word-based. It creates a
-      horizontal stream of words, ignoring all newline characters and reducing
-      extra whitespace. Its purpose is to facilitate reading, scanning, and
-      searching text. The program has a play mode that moves the reader forward
-      one word at a time, along with a configurable words per minute (WPM),
-      setting.
-    '';
-
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.matthiasbeyer ];
-    mainProgram = "fltrdr";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e33b38e0e8e..d1bb499f4f81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2153,10 +2153,6 @@ with pkgs;
     binutils = binutils-unwrapped;
   };
 
-  fltrdr = callPackage ../tools/misc/fltrdr {
-    icu = icu63;
-  };
-
   file = callPackage ../tools/misc/file {
     inherit (windows) libgnurx;
   };
