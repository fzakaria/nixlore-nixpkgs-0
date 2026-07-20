From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pleroma-bot: 0.8.6 -> 1.2.0
Date: Mon, 20 Jul 2026 21:06:19 +0000
Message-ID: <543975.patch.c3576a51da92@nixpkgs.nixlore.dev>
In-Reply-To: <543975@nixpkgs.nixlore.dev>
References: <543975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543975/commits/c3576a51da92def325b8188c1071990644cdf450
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pleroma-bot/default.nix    | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pleroma-bot/default.nix b/pkgs/development/python-modules/pleroma-bot/default.nix
index 1589a25cceb2..d4c0cbe987fb 100644
--- a/pkgs/development/python-modules/pleroma-bot/default.nix
+++ b/pkgs/development/python-modules/pleroma-bot/default.nix
@@ -9,11 +9,15 @@
   requests,
   pyaml,
   setuptools,
+  feedparser,
+  beautifulsoup4,
+  tqdm,
+  python,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pleroma-bot";
-  version = "0.8.6";
+  version = "1.2.0";
   pyproject = true;
   build-system = [ setuptools ];
   __structuredAttrs = true;
@@ -22,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "robertoszek";
     repo = "pleroma-bot";
     tag = finalAttrs.version;
-    hash = "sha256-vJxblpf3NMSyYMHeWG7vHP5AeluTtMtVxOsHgvGDHeA=";
+    hash = "sha256-my42szvkiUg6vGG6yGjDqN5LlDaertj+yA/pIcjdaLk=";
   };
 
   dependencies = [
@@ -30,13 +34,27 @@ buildPythonPackage (finalAttrs: {
     requests
     requests-oauthlib
     oauthlib
+    feedparser
+    beautifulsoup4
+    tqdm
   ];
 
+  postPatch = ''
+    substituteInPlace pleroma_bot/tests/test_{exceptions,logger}.py --replace-fail 'return' 'assert'
+  '';
+
   nativeCheckInputs = [
     pytestCheckHook
     requests-mock
   ];
 
+  disabledTestPaths = [
+    # Tries to connect to api.twitter.com
+    "pleroma_bot/tests/test_run.py::test_tweet_order"
+    # Tries to connect to api.twitter.com and pbs.twimg.com
+    "pleroma_bot/tests/test_run.py::test_main"
+  ];
+
   pythonImportsCheck = [ "pleroma_bot" ];
 
   meta = {
@@ -45,5 +63,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://robertoszek.github.io/pleroma-bot/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ robertoszek ];
+    broken = python.pythonAtLeast "3.15";
   };
 })
