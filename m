From: "etwas" <ein@etwas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitmproxy: fix build error and aioquic dependency issue
Date: Wed, 25 Feb 2026 20:05:47 +0000
Message-ID: <494138.patch.5b77ac046cb8@nixpkgs.nixlore.dev>
In-Reply-To: <494138@nixpkgs.nixlore.dev>
References: <494138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494138/commits/5b77ac046cb837cc71fa74bd6ffc36c15e617fc1
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mitmproxy/default.nix      | 34 ++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 18986c0ad7c0..975fef721a06 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -9,6 +9,7 @@
   certifi,
   cryptography,
   fetchFromGitHub,
+  fetchPypi,
   flask,
   h11,
   h2,
@@ -24,9 +25,11 @@
   pyparsing,
   pyperclip,
   pytest-asyncio,
+  pytest-cov-stub,
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
+  pythonRelaxDepsHook,
   requests,
   ruamel-yaml,
   setuptools,
@@ -37,6 +40,18 @@
   zstandard,
 }:
 
+let
+  # Workaround for https://github.com/mitmproxy/mitmproxy/pull/7953
+  # nixpkgs' aioquic was updated to 1.3.0, which contains breaking changes that are unpatched in mitmproxy as of right now
+  aioquic' = aioquic.overrideAttrs (old: rec {
+    version = "1.2.0";
+    src = fetchPypi {
+      pname = "aioquic";
+      inherit version;
+      hash = "sha256-+RJjuz9xlIxciRW01Q7jcABPIKQW9n+rPcyQVWx+cZk=";
+    };
+  });
+in
 buildPythonPackage rec {
   pname = "mitmproxy";
   version = "12.2.1";
@@ -50,19 +65,23 @@ buildPythonPackage rec {
   };
 
   pythonRelaxDeps = [
-    "urwid"
-    "zstandard"
-
     # requested by maintainer
     "brotli"
     # just keep those
     "typing-extensions"
+
+    "urwid"
+    "asgiref"
+    "pyparsing"
+    "ruamel.yaml"
+    "tornado"
+    "wsproto"
   ];
 
   build-system = [ setuptools ];
 
   dependencies = [
-    aioquic
+    aioquic'
     argon2-cffi
     asgiref
     brotli
@@ -92,6 +111,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     hypothesis
     pytest-asyncio
+    pytest-cov-stub
     pytest-timeout
     pytest-xdist
     pytestCheckHook
@@ -100,6 +120,12 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
+  postPatch = ''
+    # Rename to fix pytest exception
+    substituteInPlace pyproject.toml \
+      --replace-warn "[tool.pytest.individual_coverage]" "[tool.mitmproxy.individual_coverage]"
+  '';
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
