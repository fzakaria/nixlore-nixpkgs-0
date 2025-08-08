From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwebrx: migrate to by-name
Date: Fri, 08 Aug 2025 13:22:36 +0000
Message-ID: <432006.patch.19931713bb99@nixpkgs.nixlore.dev>
In-Reply-To: <432006@nixpkgs.nixlore.dev>
References: <432006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432006/commits/19931713bb9978e7e61cf2e98c6a5ec1387ff7a6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openwebrx: refactor package definitions
---
 pkgs/applications/radio/openwebrx/default.nix | 127 ------------------
 pkgs/by-name/op/openwebrx/package.nix         | 127 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  10 --
 3 files changed, 127 insertions(+), 137 deletions(-)
 delete mode 100644 pkgs/applications/radio/openwebrx/default.nix
 create mode 100644 pkgs/by-name/op/openwebrx/package.nix

diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
deleted file mode 100644
index b22e3dd4236f..000000000000
--- a/pkgs/applications/radio/openwebrx/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonPackage,
-  buildPythonApplication,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  setuptools,
-  libsamplerate,
-  fftwFloat,
-  rtl-sdr,
-  soapysdr-with-plugins,
-  csdr,
-  pycsdr,
-  pydigiham,
-  direwolf,
-  sox,
-  wsjtx,
-  codecserver,
-}:
-
-let
-
-  js8py = buildPythonPackage rec {
-    pname = "js8py";
-    version = "0.1.1";
-    format = "setuptools";
-
-    src = fetchFromGitHub {
-      owner = "jketterl";
-      repo = pname;
-      rev = version;
-      sha256 = "1j80zclg1cl5clqd00qqa16prz7cyc32bvxqz2mh540cirygq24w";
-    };
-
-    pythonImportsCheck = [
-      "js8py"
-      "test"
-    ];
-
-    meta = with lib; {
-      homepage = "https://github.com/jketterl/js8py";
-      description = "Library to decode the output of the js8 binary of JS8Call";
-      license = licenses.gpl3Only;
-      teams = [ teams.c3d2 ];
-    };
-  };
-
-  owrx_connector = stdenv.mkDerivation rec {
-    pname = "owrx_connector";
-    version = "0.6.0";
-
-    src = fetchFromGitHub {
-      owner = "jketterl";
-      repo = pname;
-      rev = version;
-      sha256 = "sha256-1H0TJ8QN3b6Lof5TWvyokhCeN+dN7ITwzRvEo2X8OWc=";
-    };
-
-    nativeBuildInputs = [
-      cmake
-      pkg-config
-    ];
-
-    buildInputs = [
-      libsamplerate
-      fftwFloat
-      csdr
-      rtl-sdr
-      soapysdr-with-plugins
-    ];
-
-    meta = with lib; {
-      homepage = "https://github.com/jketterl/owrx_connector";
-      description = "Set of connectors that are used by OpenWebRX to interface with SDR hardware";
-      license = licenses.gpl3Only;
-      platforms = platforms.unix;
-      teams = [ teams.c3d2 ];
-    };
-  };
-
-in
-buildPythonApplication rec {
-  pname = "openwebrx";
-  version = "1.2.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "jketterl";
-    repo = pname;
-    rev = version;
-    hash = "sha256-i3Znp5Sxs/KtJazHh2v9/2P+3cEocWB5wIpF7E4pK9s=";
-  };
-
-  propagatedBuildInputs = [
-    setuptools
-    csdr
-    pycsdr
-    pydigiham
-    js8py
-    soapysdr-with-plugins
-    owrx_connector
-    direwolf
-    sox
-    wsjtx
-    codecserver
-  ];
-
-  pythonImportsCheck = [
-    "csdr"
-    "owrx"
-    "test"
-  ];
-
-  passthru = {
-    inherit js8py owrx_connector;
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/jketterl/openwebrx";
-    description = "Simple DSP library and command-line tool for Software Defined Radio";
-    mainProgram = "openwebrx";
-    license = licenses.gpl3Only;
-    teams = [ teams.c3d2 ];
-  };
-}
diff --git a/pkgs/by-name/op/openwebrx/package.nix b/pkgs/by-name/op/openwebrx/package.nix
new file mode 100644
index 000000000000..000f783f70bc
--- /dev/null
+++ b/pkgs/by-name/op/openwebrx/package.nix
@@ -0,0 +1,127 @@
+{
+  stdenv,
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  libsamplerate,
+  fftwFloat,
+  rtl-sdr,
+  soapysdr-with-plugins,
+  csdr,
+  direwolf,
+  sox,
+  wsjtx,
+  codecserver,
+}:
+
+let
+
+  js8py = python3Packages.buildPythonPackage rec {
+    pname = "js8py";
+    version = "0.1.1";
+    format = "setuptools";
+
+    src = fetchFromGitHub {
+      owner = "jketterl";
+      repo = "js8py";
+      tag = version;
+      hash = "sha256-nAj8fI4MkAKr+LjvJQbz7Px8TVAYA9AwZYWy8Cj7AMk=";
+    };
+
+    pythonImportsCheck = [
+      "js8py"
+      "test"
+    ];
+
+    meta = {
+      homepage = "https://github.com/jketterl/js8py";
+      description = "Library to decode the output of the js8 binary of JS8Call";
+      license = lib.licenses.gpl3Only;
+      teams = with lib.teams; [ c3d2 ];
+    };
+  };
+
+  owrx_connector = stdenv.mkDerivation rec {
+    pname = "owrx_connector";
+    version = "0.6.0";
+
+    src = fetchFromGitHub {
+      owner = "jketterl";
+      repo = "owrx_connector";
+      tag = version;
+      hash = "sha256-1H0TJ8QN3b6Lof5TWvyokhCeN+dN7ITwzRvEo2X8OWc=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+    ];
+
+    buildInputs = [
+      libsamplerate
+      fftwFloat
+      csdr
+      rtl-sdr
+      soapysdr-with-plugins
+    ];
+
+    meta = {
+      homepage = "https://github.com/jketterl/owrx_connector";
+      description = "Set of connectors that are used by OpenWebRX to interface with SDR hardware";
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.unix;
+      teams = with lib.teams; [ c3d2 ];
+    };
+  };
+
+in
+python3Packages.buildPythonApplication rec {
+  pname = "openwebrx";
+  version = "1.2.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "jketterl";
+    repo = "openwebrx";
+    tag = version;
+    hash = "sha256-i3Znp5Sxs/KtJazHh2v9/2P+3cEocWB5wIpF7E4pK9s=";
+  };
+
+  dependencies =
+    with python3Packages;
+    [
+      setuptools
+      csdr
+      pycsdr
+      pydigiham
+    ]
+    ++ [
+      js8py
+      soapysdr-with-plugins
+      owrx_connector
+      direwolf
+      sox
+      wsjtx
+      codecserver
+    ];
+
+  pythonImportsCheck = [
+    "csdr"
+    "owrx"
+    "test"
+  ];
+
+  passthru = {
+    inherit js8py owrx_connector;
+  };
+
+  meta = {
+    homepage = "https://github.com/jketterl/openwebrx";
+    description = "Simple DSP library and command-line tool for Software Defined Radio";
+    mainProgram = "openwebrx";
+    license = lib.licenses.gpl3Only;
+    teams = with lib.teams; [ c3d2 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3a9bf4d938a..8265c33413b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9015,16 +9015,6 @@ with pkgs;
     openssl_3_5
     ;
 
-  openwebrx = callPackage ../applications/radio/openwebrx {
-    inherit (python3Packages)
-      buildPythonPackage
-      buildPythonApplication
-      setuptools
-      pycsdr
-      pydigiham
-      ;
-  };
-
   pcre = callPackage ../development/libraries/pcre { };
   # pcre32 seems unused
   pcre-cpp = res.pcre.override { variant = "cpp"; };
