From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mecab: move to by-name/
Date: Sat, 29 Nov 2025 01:38:00 +0000
Message-ID: <466130.patch.9a36a1fc324b@nixpkgs.nixlore.dev>
In-Reply-To: <466130@nixpkgs.nixlore.dev>
References: <466130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466130/commits/9a36a1fc324b3a8b549acd7da15986c83ea9e0c7
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mecab/base.nix    | 23 ++++++++++++++++++++
 pkgs/by-name/me/mecab/ipadic.nix  | 34 ++++++++++++++++++++++++++++++
 pkgs/by-name/me/mecab/nodic.nix   | 18 ++++++++++++++++
 pkgs/by-name/me/mecab/package.nix | 35 +++++++++++++++++++++++++++++++
 pkgs/tools/text/mecab/base.nix    | 23 --------------------
 pkgs/tools/text/mecab/default.nix | 34 ------------------------------
 pkgs/tools/text/mecab/ipadic.nix  | 31 ---------------------------
 pkgs/tools/text/mecab/nodic.nix   | 18 ----------------
 pkgs/top-level/all-packages.nix   | 10 ---------
 9 files changed, 110 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/by-name/me/mecab/base.nix
 create mode 100644 pkgs/by-name/me/mecab/ipadic.nix
 create mode 100644 pkgs/by-name/me/mecab/nodic.nix
 create mode 100644 pkgs/by-name/me/mecab/package.nix
 delete mode 100644 pkgs/tools/text/mecab/base.nix
 delete mode 100644 pkgs/tools/text/mecab/default.nix
 delete mode 100644 pkgs/tools/text/mecab/ipadic.nix
 delete mode 100644 pkgs/tools/text/mecab/nodic.nix

diff --git a/pkgs/by-name/me/mecab/base.nix b/pkgs/by-name/me/mecab/base.nix
new file mode 100644
index 000000000000..ea572104238c
--- /dev/null
+++ b/pkgs/by-name/me/mecab/base.nix
@@ -0,0 +1,23 @@
+{ fetchurl, libiconv }:
+
+finalAttrs: {
+  version = "0.996";
+
+  src = fetchurl {
+    url = "https://drive.google.com/uc?export=download&id=0B4y35FiV1wh7cENtOXlicTFaRUE";
+    name = "mecab-${finalAttrs.version}.tar.gz";
+    hash = "sha256-4HMyV4MTW3LmZhRceBu0j62lg9UiT7JJD7bBQDumnFk=";
+  };
+
+  buildInputs = [ libiconv ];
+
+  configureFlags = [
+    "--with-charset=utf8"
+  ];
+
+  # mecab uses several features that have been removed in C++17.
+  # Force the language mode to C++14, so that it can compile with clang 16.
+  makeFlags = [ "CXXFLAGS=-std=c++14" ];
+
+  doCheck = true;
+}
diff --git a/pkgs/by-name/me/mecab/ipadic.nix b/pkgs/by-name/me/mecab/ipadic.nix
new file mode 100644
index 000000000000..f32518fecb03
--- /dev/null
+++ b/pkgs/by-name/me/mecab/ipadic.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  buildPackages,
+  callPackage,
+}:
+
+let
+  mecab-nodic = callPackage ./nodic.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mecab-ipadic";
+  version = "2.7.0-20070801";
+
+  src = fetchurl {
+    url = "https://drive.google.com/uc?export=download&id=0B4y35FiV1wh7MWVlSDBCSXZMTXM";
+    name = "mecab-ipadic-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ti9SfYgcUEV2uu2cbvZWFVRlixdc5q4AlqYDB+SeNSM=";
+  };
+
+  buildInputs = [ mecab-nodic ];
+
+  configureFlags = [
+    "--with-charset=utf8"
+    "--with-dicdir=${placeholder "out"}"
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "--with-mecab-config=${lib.getExe' buildPackages.mecab "mecab-config"}"
+  ]
+  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "--with-mecab-config=${lib.getExe' (lib.getDev mecab-nodic) "mecab-config"}"
+  ];
+})
diff --git a/pkgs/by-name/me/mecab/nodic.nix b/pkgs/by-name/me/mecab/nodic.nix
new file mode 100644
index 000000000000..7dff23c6869a
--- /dev/null
+++ b/pkgs/by-name/me/mecab/nodic.nix
@@ -0,0 +1,18 @@
+{
+  stdenv,
+  fetchurl,
+  libiconv,
+}:
+
+let
+  mecab-base = import ./base.nix { inherit fetchurl libiconv; };
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  (
+    (mecab-base finalAttrs)
+    // {
+      pname = "mecab-nodic";
+    }
+  )
+)
diff --git a/pkgs/by-name/me/mecab/package.nix b/pkgs/by-name/me/mecab/package.nix
new file mode 100644
index 000000000000..1affb5bcd67a
--- /dev/null
+++ b/pkgs/by-name/me/mecab/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libiconv,
+  callPackage,
+}:
+
+let
+  mecab-base = import ./base.nix { inherit fetchurl libiconv; };
+  mecab-ipadic = callPackage ./ipadic.nix { };
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  (
+    (mecab-base finalAttrs)
+    // {
+      pname = "mecab";
+
+      postInstall = ''
+        mkdir -p $out/lib/mecab/dic
+        ln -s ${mecab-ipadic} $out/lib/mecab/dic/ipadic
+      '';
+
+      meta = {
+        description = "Japanese morphological analysis system";
+        homepage = "http://taku910.github.io/mecab";
+        license = lib.licenses.bsd3;
+        platforms = lib.platforms.unix;
+        mainProgram = "mecab";
+        maintainers = with lib.maintainers; [ auntie ];
+      };
+    }
+  )
+)
diff --git a/pkgs/tools/text/mecab/base.nix b/pkgs/tools/text/mecab/base.nix
deleted file mode 100644
index ea572104238c..000000000000
--- a/pkgs/tools/text/mecab/base.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ fetchurl, libiconv }:
-
-finalAttrs: {
-  version = "0.996";
-
-  src = fetchurl {
-    url = "https://drive.google.com/uc?export=download&id=0B4y35FiV1wh7cENtOXlicTFaRUE";
-    name = "mecab-${finalAttrs.version}.tar.gz";
-    hash = "sha256-4HMyV4MTW3LmZhRceBu0j62lg9UiT7JJD7bBQDumnFk=";
-  };
-
-  buildInputs = [ libiconv ];
-
-  configureFlags = [
-    "--with-charset=utf8"
-  ];
-
-  # mecab uses several features that have been removed in C++17.
-  # Force the language mode to C++14, so that it can compile with clang 16.
-  makeFlags = [ "CXXFLAGS=-std=c++14" ];
-
-  doCheck = true;
-}
diff --git a/pkgs/tools/text/mecab/default.nix b/pkgs/tools/text/mecab/default.nix
deleted file mode 100644
index 9cbf246aa615..000000000000
--- a/pkgs/tools/text/mecab/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  mecab-ipadic,
-  libiconv,
-}:
-
-let
-  mecab-base = import ./base.nix { inherit fetchurl libiconv; };
-in
-stdenv.mkDerivation (
-  finalAttrs:
-  (
-    (mecab-base finalAttrs)
-    // {
-      pname = "mecab";
-
-      postInstall = ''
-        mkdir -p $out/lib/mecab/dic
-        ln -s ${mecab-ipadic} $out/lib/mecab/dic/ipadic
-      '';
-
-      meta = {
-        description = "Japanese morphological analysis system";
-        homepage = "http://taku910.github.io/mecab";
-        license = lib.licenses.bsd3;
-        platforms = lib.platforms.unix;
-        mainProgram = "mecab";
-        maintainers = with lib.maintainers; [ auntie ];
-      };
-    }
-  )
-)
diff --git a/pkgs/tools/text/mecab/ipadic.nix b/pkgs/tools/text/mecab/ipadic.nix
deleted file mode 100644
index 9f49e5f1b5e4..000000000000
--- a/pkgs/tools/text/mecab/ipadic.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  mecab-nodic,
-  buildPackages,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mecab-ipadic";
-  version = "2.7.0-20070801";
-
-  src = fetchurl {
-    url = "https://drive.google.com/uc?export=download&id=0B4y35FiV1wh7MWVlSDBCSXZMTXM";
-    name = "mecab-ipadic-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ti9SfYgcUEV2uu2cbvZWFVRlixdc5q4AlqYDB+SeNSM=";
-  };
-
-  buildInputs = [ mecab-nodic ];
-
-  configureFlags = [
-    "--with-charset=utf8"
-    "--with-dicdir=${placeholder "out"}"
-  ]
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "--with-mecab-config=${lib.getExe' buildPackages.mecab "mecab-config"}"
-  ]
-  ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "--with-mecab-config=${lib.getExe' (lib.getDev mecab-nodic) "mecab-config"}"
-  ];
-})
diff --git a/pkgs/tools/text/mecab/nodic.nix b/pkgs/tools/text/mecab/nodic.nix
deleted file mode 100644
index 7dff23c6869a..000000000000
--- a/pkgs/tools/text/mecab/nodic.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  libiconv,
-}:
-
-let
-  mecab-base = import ./base.nix { inherit fetchurl libiconv; };
-in
-stdenv.mkDerivation (
-  finalAttrs:
-  (
-    (mecab-base finalAttrs)
-    // {
-      pname = "mecab-nodic";
-    }
-  )
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b44a41637980..09c334697fe8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3330,16 +3330,6 @@ with pkgs;
 
   marimo = with python3Packages; toPythonApplication marimo;
 
-  mecab =
-    let
-      mecab-nodic = callPackage ../tools/text/mecab/nodic.nix { };
-    in
-    callPackage ../tools/text/mecab {
-      mecab-ipadic = callPackage ../tools/text/mecab/ipadic.nix {
-        inherit mecab-nodic;
-      };
-    };
-
   mbutil = python310Packages.callPackage ../applications/misc/mbutil { };
 
   mcstatus = with python3Packages; toPythonApplication mcstatus;
