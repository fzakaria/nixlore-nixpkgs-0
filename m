From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] changedetection-io: 0.53.6 -> 0.70.3
Date: Mon, 09 Mar 2026 19:07:39 +0000
Message-ID: <498313.patch.ac4f5100a119@nixpkgs.nixlore.dev>
In-Reply-To: <498313@nixpkgs.nixlore.dev>
References: <498313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498313/commits/ac4f5100a1193a9257853f24ce1373f59f225e61
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dgtlmoon/changedetection.io/compare/0.53.6...0.70.3
Changelog: https://github.com/dgtlmoon/changedetection.io/releases/tag/0.70.3

Sync dependencies with upstream requirements.txt: add arrow, authlib,
feedparser, linkify-it-py, litellm, mcp-types, orjson, pydantic,
rank-bm25, rapidfuzz, regex and segno; drop flask-expects-json, janus,
jinja2-time and levenshtein (replaced upstream by rapidfuzz). playwright
stays, as the Playwright fetcher imports it but requirements.txt does
not list it.

Build with pyproject = true so the runtime dependency check catches
the next missing dependency, which is how 0.53.5 and 0.54.2 shipped
broken (https://github.com/NixOS/nixpkgs/issues/496696). pytest and
friends are dropped from the runtime requirements; upstream lists
them so users can run the suite.

Run upstream's unit test stage (tests/unit and tests/llm) and check
--version.

Upstream removed COMMERCIAL_LICENCE.md and the README's commercial
licensing clause in 0.60.7
(https://github.com/dgtlmoon/changedetection.io/pull/4445); the
project is plain Apache-2.0 again, so drop the unfree marking from
https://github.com/NixOS/nixpkgs/pull/480089.

Switch to finalAttrs, dependencies/build-system and nix-update-script.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../by-name/ch/changedetection-io/package.nix | 85 ++++++++++++++-----
 1 file changed, 64 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index 5ea42955ee64..6ccf3c4f3e29 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -1,28 +1,43 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
-  gitUpdater,
+  python3Packages,
+  nix-update-script,
+  versionCheckHook,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "changedetection-io";
-  version = "0.53.6";
-  format = "setuptools";
+  version = "0.70.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgtlmoon";
     repo = "changedetection.io";
-    tag = version;
-    hash = "sha256-j7Dw6PLGt955wfQNriRHGtsJzCd50xpHJK0fqVvzIY4=";
+    tag = finalAttrs.version;
+    hash = "sha256-Y+Fmhyj3jAisMNkp7p1baKt246v+T1Uw5JXfStNOQyQ=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   pythonRelaxDeps = true;
 
-  propagatedBuildInputs =
-    with python3.pkgs;
+  pythonRemoveDeps = [
+    # Optional, upstream skips it when missing; not packaged
+    "pyppeteerstealth"
+    # Listed in requirements.txt so users can run the test suite
+    "pytest"
+    "pytest-flask"
+    "pytest-mock"
+    "pytest-xdist"
+  ];
+
+  dependencies =
+    with python3Packages;
     [
       apprise
+      arrow
+      authlib
       babel
       beautifulsoup4
       blinker
@@ -33,11 +48,11 @@ python3.pkgs.buildPythonApplication rec {
       elementpath
       extruct
       feedgen
+      feedparser
       flask
       flask-babel
       flask-compress
       flask-cors
-      flask-expects-json
       flask-login
       flask-paginate
       flask-restful
@@ -46,32 +61,38 @@ python3.pkgs.buildPythonApplication rec {
       gevent
       greenlet
       inscriptis
-      janus
       jinja2
-      jinja2-time
       jq
       jsonpath-ng
       jsonschema
-      levenshtein
+      linkify-it-py
+      litellm
       loguru
       lxml
+      mcp-types
       openapi-core
       openpyxl
+      orjson
       paho-mqtt
       panzi-json-logic
+      # Not in requirements.txt, but the Playwright fetcher imports it
       playwright
       pluggy
       price-parser
       psutil
       puremagic
+      pydantic
       pyppeteer-ng
-      # pyppeteerstealth
       python-engineio
       python-socketio
       pytz
+      rank-bm25
+      rapidfuzz
       referencing
+      regex
       requests
       requests-file
+      segno
       selenium
       timeago
       tzdata
@@ -82,22 +103,44 @@ python3.pkgs.buildPythonApplication rec {
     ++ requests.optional-dependencies.socks
     ++ openapi-core.optional-dependencies.flask;
 
-  # tests can currently not be run in one pytest invocation and without docker
-  doCheck = false;
+  nativeCheckInputs = [
+    versionCheckHook
+  ]
+  ++ (with python3Packages; [
+    pytest-flask
+    pytest-mock
+    pytest-xdist
+    pytestCheckHook
+  ]);
+
+  # Upstream's unit test stage; the rest of the suite needs a live server
+  # per test file and network access.
+  enabledTestPaths = [
+    "changedetectionio/tests/unit"
+    "changedetectionio/tests/llm"
+  ];
+
+  # The autouse live_server fixture binds a socket for every test.
+  __darwinAllowLocalNetworking = true;
+
+  versionCheckProgramArg = "--version";
 
-  pythonImportsCheck = [ "changedetectionio" ];
+  pythonImportsCheck = [
+    "changedetectionio"
+    "changedetectionio.flask_app"
+  ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Self-hosted free open source website change detection tracking, monitoring and notification service";
     homepage = "https://github.com/dgtlmoon/changedetection.io";
-    changelog = "https://github.com/dgtlmoon/changedetection.io/releases/tag/${src.tag}";
-    license = lib.licenses.unfree;
+    changelog = "https://github.com/dgtlmoon/changedetection.io/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       mikaelfangel
       thanegill
     ];
     mainProgram = "changedetection.io";
   };
-}
+})
