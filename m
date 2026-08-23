From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-bolt: 1.29.0 -> 1.30.0
Date: Sun, 23 Aug 2026 07:51:36 +0000
Message-ID: <555662.patch.81de8ac83a81@nixpkgs.nixlore.dev>
In-Reply-To: <555662@nixpkgs.nixlore.dev>
References: <555662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555662/commits/81de8ac83a81e10bbfd3f10f4665d6a350033b9a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/slackapi/bolt-python/releases/tag/v1.30.0
---
 pkgs/development/python-modules/slack-bolt/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
index 4588046e0c26..e26c98668032 100644
--- a/pkgs/development/python-modules/slack-bolt/default.nix
+++ b/pkgs/development/python-modules/slack-bolt/default.nix
@@ -5,6 +5,7 @@
 
   # build-system
   setuptools,
+  pkg-resources-backport,
 
   # dependencies
   slack-sdk,
@@ -34,21 +35,21 @@
 
   # tests
   docker,
-  pytest-asyncio_0,
+  pytest-asyncio,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "slack-bolt";
-  version = "1.29.0";
+  version = "1.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "bolt-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3U15V++q/x73LuEgw9uWaIGWulJmPkmkpUxxK1EXuzU=";
+    hash = "sha256-B9yE2nZ+GF2s2pj5mCaVUiV2rSr6ilaXgQUiLB0XVRQ=";
   };
 
   build-system = [ setuptools ];
@@ -85,7 +86,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     docker
-    pytest-asyncio_0
+    pkg-resources-backport
+    pytest-asyncio
     pytestCheckHook
     writableTmpDirAsHomeHook
   ]
