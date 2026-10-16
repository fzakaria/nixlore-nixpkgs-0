From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/37] home-assistant: 2026.10.1 -> 2026.10.2
Date: Fri, 16 Oct 2026 21:01:54 +0000
Message-ID: <574983.patch.45df0d1d3128@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/45df0d1d312869ac949b5721868af43b77fe7177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant/core/compare/2026.10.1...2026.10.2

Changelog: https://github.com/home-assistant/core/releases/tag/2026.10.2
---
 pkgs/servers/home-assistant/component-packages.nix       | 6 ++----
 pkgs/servers/home-assistant/default.nix                  | 6 +++---
 pkgs/servers/home-assistant/update-component-packages.py | 1 +
 3 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7900cf0eebcd..5729ec104a3b 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.10.1";
+  version = "2026.10.2";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -885,8 +885,7 @@
       ];
     "broadlink" =
       ps: with ps; [
-        python-broadlink
-      ];
+      ]; # missing inputs: broadlink-async
     "brother" =
       ps: with ps; [
         brother
@@ -8542,7 +8541,6 @@
     "brands"
     "braviatv"
     "bring"
-    "broadlink"
     "brother"
     "brottsplatskartan"
     "brunt"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 2e9bf58e39aa..aef863c05ffd 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -150,7 +150,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.10.1";
+  hassVersion = "2026.10.2";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -171,13 +171,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-f2/TKCp47cy+2jxyHnd0UM700mCWO42fYDu0ZACPOU4=";
+    hash = "sha256-SIodDoo79MrCJPr+9fqXvs7Xbhz7Ei4AUonp9oECGng=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-fIr3Ove0ludyahl1u/Asyub9VDpNDwyq2WkOZWd5sBU=";
+    hash = "sha256-isFwBI1EwsmZPC+hrA7puokpEqrHTGVROe9a97DCFrs=";
   };
 
   build-system = with python3Packages; [
diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index 820a51cba3fc..ec8d4c5e196a 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -45,6 +45,7 @@ PKG_PREFERENCES = {
     "fints": "fints",
     "HAP-python": "hap-python",
     "ha-av": "av",
+    "mcp": "mcp",
     "numpy": "numpy",
     "ollama-hass": "ollama",
     "paho-mqtt": "paho-mqtt",
