From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stalwart_0_16.spam-filter: simplify build
Date: Tue, 28 Jul 2026 10:43:53 +0000
Message-ID: <546624.patch.0cdf113f3812@nixpkgs.nixlore.dev>
In-Reply-To: <546624@nixpkgs.nixlore.dev>
References: <546624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546624/commits/0cdf113f3812ceb75712bc891132f2a88fb96c9f
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stalwart v0.16 doesn't need the `spam-filter.toml` file, so let's get
rid of it.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 ...e-rules-json-use-current-working-dir.patch | 21 ----------
 pkgs/by-name/st/stalwart_0_16/spam-filter.nix | 40 ++++---------------
 2 files changed, 8 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/st/stalwart_0_16/spam-filter-generate-rules-json-use-current-working-dir.patch

diff --git a/pkgs/by-name/st/stalwart_0_16/spam-filter-generate-rules-json-use-current-working-dir.patch b/pkgs/by-name/st/stalwart_0_16/spam-filter-generate-rules-json-use-current-working-dir.patch
deleted file mode 100644
index b11e4a83b96c..000000000000
--- a/pkgs/by-name/st/stalwart_0_16/spam-filter-generate-rules-json-use-current-working-dir.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/generate_rules_json.py b/generate_rules_json.py
-index d0977d3..c54e976 100644
---- a/generate_rules_json.py
-+++ b/generate_rules_json.py
-@@ -1,6 +1,7 @@
- #!/usr/bin/env python3
- import json
- import gzip
-+import os
- from pathlib import Path
- 
- try:
-@@ -11,7 +12,7 @@ except ImportError:
-     except ImportError:
-         raise ImportError("Install tomli: pip install tomli")
- 
--BASE_DIR = Path(__file__).parent
-+BASE_DIR = Path(os.getcwd())
- 
- def load_toml(path: Path) -> dict:
-     raw = path.read_text(encoding="utf-8")
diff --git a/pkgs/by-name/st/stalwart_0_16/spam-filter.nix b/pkgs/by-name/st/stalwart_0_16/spam-filter.nix
index 934a88b0722e..3573a1911890 100644
--- a/pkgs/by-name/st/stalwart_0_16/spam-filter.nix
+++ b/pkgs/by-name/st/stalwart_0_16/spam-filter.nix
@@ -1,38 +1,13 @@
 {
   lib,
   fetchFromGitHub,
-  stdenv,
+  stdenvNoCC,
   stalwart_0_16,
   nix-update-script,
-  python3Packages,
+  python3,
 }:
-let
-  generate_rules_json =
-    {
-      src,
-      version,
-    }:
-    python3Packages.buildPythonApplication {
-      pname = "generate_rules_json";
-      inherit src version;
-      __structuredAttrs = true;
-      format = "other";
-      dontBuild = true;
-      dependencies = [ python3Packages.tomli ];
-      installPhase = ''
-        runHook preInstall
-        mkdir -p $out/bin
-        cp generate_rules_json.py $out/bin/generate_rules_json
-        chmod +x $out/bin/generate_rules_json
-        runHook postInstall
-      '';
-      postFixup = ''
-        wrapPythonPrograms
-      '';
-      patches = [ ./spam-filter-generate-rules-json-use-current-working-dir.patch ];
-    };
-in
-stdenv.mkDerivation (finalAttrs: {
+
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spam-filter";
   version = "3.0.0";
 
@@ -45,17 +20,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  nativeBuildInputs = [ python3 ];
+
   buildPhase = ''
     runHook preBuild
-    ${generate_rules_json { inherit (finalAttrs) src version; }}/bin/generate_rules_json
+    python3 generate_rules_json.py
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
     mkdir -p $out
-    cp spam-filter.toml $out/
-    cp spam-filter-rules.json.gz $out/
+    cp spam-filter-rules.json.gz $out
     runHook postInstall
   '';
 
