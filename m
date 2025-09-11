From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nuspell: to by-name
Date: Thu, 11 Sep 2025 19:04:16 +0000
Message-ID: <442139.patch.c497663ffc27@nixpkgs.nixlore.dev>
In-Reply-To: <442139@nixpkgs.nixlore.dev>
References: <442139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442139/commits/c497663ffc27d338c2a6ea40aca2f65220546189
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuspell/package.nix           | 60 +++++++++++++++++++
 pkgs/by-name/nu/nuspell/wrapper.nix           | 19 ++++++
 .../development/libraries/nuspell/default.nix | 60 -------------------
 .../development/libraries/nuspell/wrapper.nix | 19 ------
 4 files changed, 79 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/nu/nuspell/package.nix
 create mode 100644 pkgs/by-name/nu/nuspell/wrapper.nix
 delete mode 100644 pkgs/development/libraries/nuspell/default.nix
 delete mode 100644 pkgs/development/libraries/nuspell/wrapper.nix

diff --git a/pkgs/by-name/nu/nuspell/package.nix b/pkgs/by-name/nu/nuspell/package.nix
new file mode 100644
index 000000000000..c8c676c27d04
--- /dev/null
+++ b/pkgs/by-name/nu/nuspell/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  buildPackages,
+  pkg-config,
+  icu,
+  catch2_3,
+  enableManpages ? buildPackages.pandoc.compiler.bootstrapAvailable,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nuspell";
+  version = "5.1.6";
+
+  src = fetchFromGitHub {
+    owner = "nuspell";
+    repo = "nuspell";
+    rev = "v${version}";
+    hash = "sha256-U/lHSxpKsBnamf4ikE2aIjEPSU5fxjtuSmhZR0jxMAI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optionals enableManpages [
+    buildPackages.pandoc
+  ];
+
+  buildInputs = [ catch2_3 ];
+
+  propagatedBuildInputs = [ icu ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=YES"
+  ]
+  ++ lib.optionals (!enableManpages) [
+    "-DBUILD_DOCS=OFF"
+  ];
+
+  doCheck = true;
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  meta = with lib; {
+    description = "Free and open source C++ spell checking library";
+    mainProgram = "nuspell";
+    homepage = "https://nuspell.github.io/";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ fpletz ];
+    license = licenses.lgpl3Plus;
+    changelog = "https://github.com/nuspell/nuspell/blob/v${version}/CHANGELOG.md";
+  };
+}
diff --git a/pkgs/by-name/nu/nuspell/wrapper.nix b/pkgs/by-name/nu/nuspell/wrapper.nix
new file mode 100644
index 000000000000..4bb97e623d38
--- /dev/null
+++ b/pkgs/by-name/nu/nuspell/wrapper.nix
@@ -0,0 +1,19 @@
+{
+  stdenv,
+  lib,
+  nuspell,
+  makeWrapper,
+  dicts ? [ ],
+}:
+
+let
+  searchPath = lib.makeSearchPath "share/hunspell" dicts;
+in
+stdenv.mkDerivation {
+  name = (lib.appendToName "with-dicts" nuspell).name;
+  nativeBuildInputs = [ makeWrapper ];
+  buildCommand = ''
+    makeWrapper ${nuspell}/bin/nuspell $out/bin/nuspell --prefix DICPATH : ${lib.escapeShellArg searchPath}
+  '';
+  meta = removeAttrs nuspell.meta [ "outputsToInstall" ];
+}
diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
deleted file mode 100644
index c8c676c27d04..000000000000
--- a/pkgs/development/libraries/nuspell/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  buildPackages,
-  pkg-config,
-  icu,
-  catch2_3,
-  enableManpages ? buildPackages.pandoc.compiler.bootstrapAvailable,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nuspell";
-  version = "5.1.6";
-
-  src = fetchFromGitHub {
-    owner = "nuspell";
-    repo = "nuspell";
-    rev = "v${version}";
-    hash = "sha256-U/lHSxpKsBnamf4ikE2aIjEPSU5fxjtuSmhZR0jxMAI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ]
-  ++ lib.optionals enableManpages [
-    buildPackages.pandoc
-  ];
-
-  buildInputs = [ catch2_3 ];
-
-  propagatedBuildInputs = [ icu ];
-
-  cmakeFlags = [
-    "-DBUILD_TESTING=YES"
-  ]
-  ++ lib.optionals (!enableManpages) [
-    "-DBUILD_DOCS=OFF"
-  ];
-
-  doCheck = true;
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-  ];
-
-  meta = with lib; {
-    description = "Free and open source C++ spell checking library";
-    mainProgram = "nuspell";
-    homepage = "https://nuspell.github.io/";
-    platforms = platforms.all;
-    maintainers = with maintainers; [ fpletz ];
-    license = licenses.lgpl3Plus;
-    changelog = "https://github.com/nuspell/nuspell/blob/v${version}/CHANGELOG.md";
-  };
-}
diff --git a/pkgs/development/libraries/nuspell/wrapper.nix b/pkgs/development/libraries/nuspell/wrapper.nix
deleted file mode 100644
index 4bb97e623d38..000000000000
--- a/pkgs/development/libraries/nuspell/wrapper.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  stdenv,
-  lib,
-  nuspell,
-  makeWrapper,
-  dicts ? [ ],
-}:
-
-let
-  searchPath = lib.makeSearchPath "share/hunspell" dicts;
-in
-stdenv.mkDerivation {
-  name = (lib.appendToName "with-dicts" nuspell).name;
-  nativeBuildInputs = [ makeWrapper ];
-  buildCommand = ''
-    makeWrapper ${nuspell}/bin/nuspell $out/bin/nuspell --prefix DICPATH : ${lib.escapeShellArg searchPath}
-  '';
-  meta = removeAttrs nuspell.meta [ "outputsToInstall" ];
-}
