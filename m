From: "MayNiklas" <info@niklas-steffen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoolman: 0.23.1 -> 0.27.1
Date: Sun, 13 Sep 2026 15:24:06 +0000
Message-ID: <562916.patch.7c001a903dbb@nixpkgs.nixlore.dev>
In-Reply-To: <562916@nixpkgs.nixlore.dev>
References: <562916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562916/commits/7c001a903dbb5b473f05f5d0b4f0775b2856e7f7
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/spoolman.nix |  2 +-
 pkgs/by-name/sp/spoolman/common.nix      |  5 ++-
 pkgs/by-name/sp/spoolman/frontend-v2.nix | 43 ++++++++++++++++++++++++
 pkgs/by-name/sp/spoolman/frontend.nix    |  3 +-
 pkgs/by-name/sp/spoolman/package.nix     | 33 +++++++++++-------
 5 files changed, 68 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/sp/spoolman/frontend-v2.nix

diff --git a/nixos/modules/services/misc/spoolman.nix b/nixos/modules/services/misc/spoolman.nix
index 6c115c8ca815..3e871239c955 100644
--- a/nixos/modules/services/misc/spoolman.nix
+++ b/nixos/modules/services/misc/spoolman.nix
@@ -22,7 +22,7 @@ in
         SPOOLMAN_AUTOMATIC_BACKUP = "TRUE";
         SPOOLMAN_BASE_PATH = "/spoolman";
         SPOOLMAN_METRICS_ENABLED = "TRUE";
-        SPOOLMAN_CORS_ORIGIN = "source1.domain.com:p1, source2.domain.com:p2";
+        SPOOLMAN_CORS_ORIGIN = "https://source1.domain.com,http://source2.domain.com:8080";
       };
       description = ''
         Environment variables to be passed to the spoolman service.
diff --git a/pkgs/by-name/sp/spoolman/common.nix b/pkgs/by-name/sp/spoolman/common.nix
index 95b160cba3c1..98927182c8fd 100644
--- a/pkgs/by-name/sp/spoolman/common.nix
+++ b/pkgs/by-name/sp/spoolman/common.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitHub }:
 let
-  version = "0.23.1";
+  version = "0.27.1";
 in
 {
   inherit version;
@@ -9,7 +9,7 @@ in
     owner = "Donkie";
     repo = "Spoolman";
     rev = "v${version}";
-    hash = "sha256-Oa/cNmpc0hWRf0EQI5aXIE/p9//Sos5Nj3QFEjKgj5o=";
+    hash = "sha256-DR5m+aQCTYgqgCAqJPd6yx2t9tkf6je7Z04RO8wi2GQ=";
   };
 
   meta = {
@@ -20,6 +20,5 @@ in
       MayNiklas
       pinpox
     ];
-    mainProgram = "spoolman";
   };
 }
diff --git a/pkgs/by-name/sp/spoolman/frontend-v2.nix b/pkgs/by-name/sp/spoolman/frontend-v2.nix
new file mode 100644
index 000000000000..407bca1fe424
--- /dev/null
+++ b/pkgs/by-name/sp/spoolman/frontend-v2.nix
@@ -0,0 +1,43 @@
+{
+  buildNpmPackage,
+  callPackage,
+  fetchurl,
+}:
+let
+  common = callPackage ./common.nix { };
+  messageFormatPlugin = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4.4.4/dist/index.js";
+    hash = "sha256-siz2DrKLPIw84ftjAGEaBVLxLQ2ZXTfE3SyW462AxkU=";
+  };
+  functionMatcherPlugin = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/@inlang/plugin-m-function-matcher@2.2.9/dist/index.js";
+    hash = "sha256-hYYvYwV5O1a/2a/lNosJbmP7Kuqzi3eZwFFRe+NJnAs=";
+  };
+  i18nextPlugin = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/@inlang/plugin-i18next@6.2.4/dist/index.js";
+    hash = "sha256-M0aMIHfS2AZb3zpAykuUrslGgYB0CRrLTx2dOdRrvwg=";
+  };
+in
+
+buildNpmPackage {
+  pname = "spoolman-frontend-v2";
+
+  inherit (common) version;
+
+  src = "${common.src}/client_v2";
+
+  npmDepsHash = "sha256-7/JVwL1E7A9KgWFgtH5sq/OgmO3QwaoPab7ik0EPA9w=";
+
+  postPatch = ''
+    substituteInPlace project.inlang/settings.json \
+      --replace-fail "https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4/dist/index.js" "${messageFormatPlugin}" \
+      --replace-fail "https://cdn.jsdelivr.net/npm/@inlang/plugin-m-function-matcher@2/dist/index.js" "${functionMatcherPlugin}" \
+      --replace-fail "https://cdn.jsdelivr.net/npm/@inlang/plugin-i18next@latest/dist/index.js" "${i18nextPlugin}"
+  '';
+
+  installPhase = "cp -r build $out";
+
+  meta = common.meta // {
+    description = "Spoolman Svelte frontend";
+  };
+}
diff --git a/pkgs/by-name/sp/spoolman/frontend.nix b/pkgs/by-name/sp/spoolman/frontend.nix
index 87d5f474f2ca..c8640ff51568 100644
--- a/pkgs/by-name/sp/spoolman/frontend.nix
+++ b/pkgs/by-name/sp/spoolman/frontend.nix
@@ -10,7 +10,7 @@ buildNpmPackage {
 
   src = "${common.src}/client";
 
-  npmDepsHash = "sha256-8ojD7xMxRE9+b4O7vJdwKwrg8aYukYc3l+LF5enKFgA=";
+  npmDepsHash = "sha256-FqIrtbwo0vmzotzl8EfDhiiP64+BPxrs9jeTced2UtA=";
 
   VITE_APIURL = "/api/v1";
 
@@ -18,6 +18,5 @@ buildNpmPackage {
 
   meta = common.meta // {
     description = "Spoolman frontend";
-    mainProgram = "spoolman-frontend";
   };
 }
diff --git a/pkgs/by-name/sp/spoolman/package.nix b/pkgs/by-name/sp/spoolman/package.nix
index 6d91dfd2d56a..6885e962ee4e 100644
--- a/pkgs/by-name/sp/spoolman/package.nix
+++ b/pkgs/by-name/sp/spoolman/package.nix
@@ -1,5 +1,5 @@
 {
-  python312,
+  python3,
   lib,
   callPackage,
   writeShellScript,
@@ -9,13 +9,22 @@
 let
   common = callPackage ./common.nix { };
   frontend = callPackage ./frontend.nix { };
-  python = python312;
-  hishel_0_1 = python.pkgs.hishel.overrideAttrs (old: rec {
+  frontend-v2 = callPackage ./frontend-v2.nix { };
+  python = python3;
+  # Spoolman still uses the Hishel 0.1 cache API, but nixpkgs has Hishel 1.x.
+  hishel_0_1 = python.pkgs.hishel.overridePythonAttrs (old: rec {
     version = "0.1.5";
     src = old.src.override {
       tag = version;
       hash = "sha256-OyQR/ruowNk5z4ITRHcIJn1kc0xLZiofmxajf6hNR9k=";
     };
+    dependencies =
+      old.dependencies
+      ++ (with python.pkgs; [
+        anyio
+        anysqlite
+        httpx
+      ]);
   });
 in
 
@@ -26,28 +35,27 @@ python.pkgs.buildPythonPackage rec {
 
   pyproject = true;
 
+  build-system = [ python.pkgs.setuptools ];
+
   nativeBuildInputs = [
     makeWrapper
-    python.pkgs.setuptools
     python.pkgs.pythonRelaxDepsHook
   ];
 
+  # The cbor2 upper bound avoids a Rust build on armv7
   pythonRelaxDeps = [
+    "cbor2"
     "setuptools"
     "websockets"
   ];
 
   postPatch = ''
+    # nixpkgs provides psycopg2 instead of the bundled-binary distribution.
     substituteInPlace pyproject.toml --replace-fail psycopg2-binary psycopg2
 
-    # upstream removed [build-system] in 0.23.x, causing setuptools
-    # to fail on the flat layout with multiple top-level directories
+    # Limit setuptools discovery to the Python package in upstream's flat tree.
     cat >> pyproject.toml <<EOF
 
-    [build-system]
-    requires = ["setuptools"]
-    build-backend = "setuptools.build_meta"
-
     [tool.setuptools.packages.find]
     include = ["spoolman*"]
     EOF
@@ -57,8 +65,8 @@ python.pkgs.buildPythonPackage rec {
     uvloop
     alembic
     aiomysql
-    anysqlite
     asyncpg
+    cbor2
     fastapi
     hishel_0_1
     httptools
@@ -85,9 +93,10 @@ python.pkgs.buildPythonPackage rec {
       '';
     in
     ''
-      mkdir -p $out/runpath/client/dist $out/bin
+      mkdir -p $out/runpath/client/dist $out/runpath/client_v2/build $out/bin
       cp -r $src/* $out/runpath
       cp -r ${frontend}/* $out/runpath/client/dist
+      cp -r ${frontend-v2}/* $out/runpath/client_v2/build
 
       makeWrapper ${start_script} $out/bin/spoolman \
       --chdir $out/runpath \
