From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.urlscan-python: 0.0.1 -> 2026.08.18
Date: Wed, 26 Aug 2026 15:09:00 +0000
Message-ID: <556756.patch.14bc0ffbb966@nixpkgs.nixlore.dev>
In-Reply-To: <556756@nixpkgs.nixlore.dev>
References: <556756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556756/commits/14bc0ffbb96617b9d5de37f5c7d79bb005d6f2d0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/urlscan/urlscan-python/releases/tag/v2026.08.18
---
 .../python-modules/urlscan-python/default.nix         | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urlscan-python/default.nix b/pkgs/development/python-modules/urlscan-python/default.nix
index 679471a1917c..79d9847aec8d 100644
--- a/pkgs/development/python-modules/urlscan-python/default.nix
+++ b/pkgs/development/python-modules/urlscan-python/default.nix
@@ -9,19 +9,20 @@
   pytest-randomly,
   pytest-timeout,
   pytestCheckHook,
+  python-dotenv,
   uv-dynamic-versioning,
 }:
 
 buildPythonPackage rec {
   pname = "urlscan-python";
-  version = "0.0.1";
+  version = "2026.08.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "urlscan";
     repo = "urlscan-python";
     tag = "v${version}";
-    hash = "sha256-HkovBmmVvUYA5U43w5TUOcwhZAN/0o0BETd1s9R940w=";
+    hash = "sha256-N7l4+Izn0fhRuoOejtR4/WHTxfoaQVWM6EdSIB0wm+0=";
   };
 
   build-system = [
@@ -37,10 +38,16 @@ buildPythonPackage rec {
     pytest-randomly
     pytest-timeout
     pytestCheckHook
+    python-dotenv
   ];
 
   pythonImportsCheck = [ "urlscan" ];
 
+  disabledTestPaths = [
+    # Tests require an API key
+    "tests/integration"
+  ];
+
   meta = {
     description = "Python API client for urlscan.io";
     homepage = "https://github.com/urlscan/urlscan-python/";
