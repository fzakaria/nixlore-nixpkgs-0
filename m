From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.{pyppeteer-ng,price-parser,panzi-json-logic}: add passthru.updateScript
Date: Tue, 02 Dec 2025 20:02:09 +0000
Message-ID: <467249.patch.b3b340814c0d@nixpkgs.nixlore.dev>
In-Reply-To: <467249@nixpkgs.nixlore.dev>
References: <467249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467249/commits/b3b340814c0d4ae2600ec020ecb19ed3d8a91510
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panzi-json-logic/default.nix | 3 +++
 pkgs/development/python-modules/price-parser/default.nix     | 3 +++
 pkgs/development/python-modules/pyppeteer-ng/default.nix     | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/panzi-json-logic/default.nix b/pkgs/development/python-modules/panzi-json-logic/default.nix
index 292c42f14a1d..28a8ee0a38fd 100644
--- a/pkgs/development/python-modules/panzi-json-logic/default.nix
+++ b/pkgs/development/python-modules/panzi-json-logic/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   unittestCheckHook,
   setuptools,
 }:
@@ -24,6 +25,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "json_logic" ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Pure Python 3 JsonLogic and CertLogic implementation.";
     homepage = "https://github.com/panzi/panzi-json-logic";
diff --git a/pkgs/development/python-modules/price-parser/default.nix b/pkgs/development/python-modules/price-parser/default.nix
index 0eb2a7a68eaf..ecbed54a7c36 100644
--- a/pkgs/development/python-modules/price-parser/default.nix
+++ b/pkgs/development/python-modules/price-parser/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   pytestCheckHook,
   setuptools,
   pytest-cov-stub,
@@ -31,6 +32,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "price_parser" ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Extract price amount and currency symbol from a raw text string";
     homepage = "https://github.com/scrapinghub/price-parser";
diff --git a/pkgs/development/python-modules/pyppeteer-ng/default.nix b/pkgs/development/python-modules/pyppeteer-ng/default.nix
index 0fd6e8acf27c..b6e4e1165b84 100644
--- a/pkgs/development/python-modules/pyppeteer-ng/default.nix
+++ b/pkgs/development/python-modules/pyppeteer-ng/default.nix
@@ -4,6 +4,7 @@
   aiohttp,
   appdirs,
   buildPythonPackage,
+  gitUpdater,
   certifi,
   diff-match-patch,
   fetchFromGitHub,
@@ -147,6 +148,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyppeteer" ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Headless chrome/chromium automation library (unofficial port of puppeteer)";
     mainProgram = "pyppeteer-install";
