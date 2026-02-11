From: "Brantes" <58346706+pedrobrantes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mcp-gateway: fix nix fmt error
Date: Wed, 11 Feb 2026 01:50:11 +0000
Message-ID: <489276.patch.46bcf9a43a57@nixpkgs.nixlore.dev>
In-Reply-To: <489276@nixpkgs.nixlore.dev>
References: <489276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489276/commits/46bcf9a43a57ea4d24f49f301807c37a6f9693ad
X-GitHub-Login: pedrobrantes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-gateway/package.nix       |  2 +-
 .../presidio-analyzer/default.nix             | 25 ++++++++-------
 .../presidio-anonymizer/default.nix           | 21 +++++++------
 .../python-modules/xetrack/default.nix        | 31 ++++++++++---------
 pkgs/top-level/python-packages.nix            | 16 +++++-----
 5 files changed, 49 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-gateway/package.nix b/pkgs/by-name/mc/mcp-gateway/package.nix
index 0d74bce1a9e3..f4e02c1a6e65 100644
--- a/pkgs/by-name/mc/mcp-gateway/package.nix
+++ b/pkgs/by-name/mc/mcp-gateway/package.nix
@@ -48,4 +48,4 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ brantes ];
     mainProgram = "mcp-gateway";
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/presidio-analyzer/default.nix b/pkgs/development/python-modules/presidio-analyzer/default.nix
index 04421e0f0207..82bc6854e076 100644
--- a/pkgs/development/python-modules/presidio-analyzer/default.nix
+++ b/pkgs/development/python-modules/presidio-analyzer/default.nix
@@ -1,14 +1,15 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, setuptools
-, wheel
-, poetry-core
-, phonenumbers
-, pyyaml
-, regex
-, spacy
-, tldextract
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  poetry-core,
+  phonenumbers,
+  pyyaml,
+  regex,
+  spacy,
+  tldextract,
 }:
 
 buildPythonPackage rec {
@@ -47,4 +48,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ brantes ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/presidio-anonymizer/default.nix b/pkgs/development/python-modules/presidio-anonymizer/default.nix
index 9ba5d36a3dbc..b9d11e61abaf 100644
--- a/pkgs/development/python-modules/presidio-anonymizer/default.nix
+++ b/pkgs/development/python-modules/presidio-anonymizer/default.nix
@@ -1,12 +1,13 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, setuptools
-, wheel
-, poetry-core
-, presidio-analyzer
-, spacy
-, cryptography
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  poetry-core,
+  presidio-analyzer,
+  spacy,
+  cryptography,
 }:
 
 buildPythonPackage rec {
@@ -48,4 +49,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ brantes ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/xetrack/default.nix b/pkgs/development/python-modules/xetrack/default.nix
index a4a6e221cae4..5a1317a0f56b 100644
--- a/pkgs/development/python-modules/xetrack/default.nix
+++ b/pkgs/development/python-modules/xetrack/default.nix
@@ -1,17 +1,18 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, poetry-core
-, setuptools
-, wheel
-, pandas
-, cloudpickle
-, coolname
-, loguru
-, psutil
-, tabulate
-, typer
-, xxhash
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  setuptools,
+  wheel,
+  pandas,
+  cloudpickle,
+  coolname,
+  loguru,
+  psutil,
+  tabulate,
+  typer,
+  xxhash,
 }:
 
 buildPythonPackage rec {
@@ -49,4 +50,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ brantes ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 619944db6477..bd34f354bc6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4887,6 +4887,8 @@ self: super: with self; {
 
   emv = callPackage ../development/python-modules/emv { };
 
+  en_core_web_lg = spacy-models.en_core_web_lg;
+
   enaml = callPackage ../development/python-modules/enaml { };
 
   enamlx = callPackage ../development/python-modules/enamlx { };
@@ -12457,10 +12459,6 @@ self: super: with self; {
 
   praw = callPackage ../development/python-modules/praw { };
 
-  presidio-analyzer = callPackage ../development/python-modules/presidio-analyzer { };
-
-  presidio-anonymizer = callPackage ../development/python-modules/presidio-anonymizer { };
-
   prawcore = callPackage ../development/python-modules/prawcore { };
 
   prayer-times-calculator-offline =
@@ -12487,6 +12485,10 @@ self: super: with self; {
 
   preshed = callPackage ../development/python-modules/preshed { };
 
+  presidio-analyzer = callPackage ../development/python-modules/presidio-analyzer { };
+
+  presidio-anonymizer = callPackage ../development/python-modules/presidio-anonymizer { };
+
   presto-python-client = callPackage ../development/python-modules/presto-python-client { };
 
   pretend = callPackage ../development/python-modules/pretend { };
@@ -17635,8 +17637,6 @@ self: super: with self; {
 
   spacy-models = callPackage ../development/python-modules/spacy/models.nix { inherit (pkgs) jq; };
 
-  en_core_web_lg = spacy-models.en_core_web_lg;
-
   spacy-pkuseg = callPackage ../development/python-modules/spacy-pkuseg { };
 
   spacy-transformers = callPackage ../development/python-modules/spacy-transformers { };
@@ -20741,8 +20741,6 @@ self: super: with self; {
 
   xcffib = callPackage ../development/python-modules/xcffib { };
 
-  xetrack = callPackage ../development/python-modules/xetrack { };
-
   xclim = callPackage ../development/python-modules/xclim { };
 
   xdg = callPackage ../development/python-modules/xdg { };
@@ -20763,6 +20761,8 @@ self: super: with self; {
 
   xen = toPythonModule (pkgs.xen.override { python3Packages = self; });
 
+  xetrack = callPackage ../development/python-modules/xetrack { };
+
   xformers = callPackage ../development/python-modules/xformers {
     inherit (pkgs.llvmPackages) openmp;
   };
