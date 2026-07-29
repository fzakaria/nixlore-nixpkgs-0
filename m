From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.home-assistant-chip-wheels: fix cross compilation
Date: Wed, 29 Jul 2026 09:55:44 +0000
Message-ID: <547037.patch.806660e79deb@nixpkgs.nixlore.dev>
In-Reply-To: <547037@nixpkgs.nixlore.dev>
References: <547037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547037/commits/806660e79deba82c3523dbf08d95fe319dd9dc2e
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant-chip-wheels/default.nix    | 142 +++++++-----------
 1 file changed, 53 insertions(+), 89 deletions(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index 0ff3cc2c9dab..47ee6864fb91 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -1,65 +1,24 @@
 {
-  aiohttp,
-  alive-progress,
-  ast-serialize,
   build,
   clang-tools,
   click,
-  colorama,
-  coloredlogs,
-  cryptography,
-  debugpy,
-  diskcache,
   fetchFromGitHub,
   fetchpatch,
   glib,
   gn,
-  googleapis-common-protos,
-  ipython,
   jinja2,
-  json5,
-  jsonschema,
   lark,
   lib,
   libnl,
-  mobly,
-  mypy,
-  mypy-protobuf,
   ninja,
   openssl,
-  packaging,
-  parameterized,
   pip-tools,
   pkg-config,
   pkgconfig,
-  prompt-toolkit,
-  protobuf,
-  psutil,
-  ptpython,
-  pyelftools,
-  pyfakefs,
-  pygments,
-  pykwalify,
-  pyperclip,
-  pyserial,
   python,
-  python-daemon,
   python-path,
-  pyyaml,
-  requests,
   setuptools,
-  six,
-  sphinx,
-  sphinx-argparse,
-  sphinx-design,
   stdenv,
-  tabulate,
-  tomli,
-  tornado,
-  types-pyyaml,
-  types-requests,
-  watchdog,
-  websockets,
   zap-chip,
 }:
 
@@ -194,54 +153,57 @@ stdenv.mkDerivation rec {
   env.PIP_NO_INDEX = "1";
   env.PIP_FIND_LINKS =
     let
-      dependencies = [
-        aiohttp
-        alive-progress
-        ast-serialize
-        colorama
-        coloredlogs
-        click
-        cryptography
-        debugpy
-        diskcache
-        googleapis-common-protos
-        ipython
-        jinja2
-        json5
-        jsonschema
-        lark
-        mobly
-        mypy
-        mypy-protobuf
-        packaging
-        parameterized
-        pkgconfig
-        prompt-toolkit
-        protobuf
-        psutil
-        ptpython
-        pyfakefs
-        pyelftools
-        pygments
-        pykwalify
-        pyperclip
-        pyserial
-        python-daemon
-        python-path
-        pyyaml
-        requests
-        six
-        sphinx
-        sphinx-argparse
-        sphinx-design
-        tabulate
-        tomli
-        tornado
-        types-pyyaml
-        types-requests
-        watchdog
-        websockets
-      ];
+      # these packages are needed at build-time, so we need to pull them from pythonOnBuildForHost
+      dependencies = lib.attrValues {
+        inherit (python.pythonOnBuildForHost.pkgs)
+          aiohttp
+          alive-progress
+          ast-serialize
+          colorama
+          coloredlogs
+          click
+          cryptography
+          debugpy
+          diskcache
+          googleapis-common-protos
+          ipython
+          jinja2
+          json5
+          jsonschema
+          lark
+          mobly
+          mypy
+          mypy-protobuf
+          packaging
+          parameterized
+          pkgconfig
+          prompt-toolkit
+          protobuf
+          psutil
+          ptpython
+          pyfakefs
+          pyelftools
+          pygments
+          pykwalify
+          pyperclip
+          pyserial
+          python-daemon
+          python-path
+          pyyaml
+          requests
+          six
+          sphinx
+          sphinx-argparse
+          sphinx-design
+          tabulate
+          tomli
+          tornado
+          types-pyyaml
+          types-requests
+          watchdog
+          websockets
+          ;
+      };
       filterNull = list: lib.filter (dep: dep != null) list;
       toItem = dep: {
         inherit dep;
@@ -272,6 +234,8 @@ stdenv.mkDerivation rec {
     ''target_cc="${stdenv.cc.targetPrefix}cc"''
     ''target_cxx="${stdenv.cc.targetPrefix}c++"''
     ''target_ar="${stdenv.cc.targetPrefix}ar"''
+    # Needed for cross-compilation
+    ''pkg_config="${stdenv.cc.targetPrefix}pkg-config"''
   ];
 
   preBuild = ''
