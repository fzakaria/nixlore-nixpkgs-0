From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geocachingapi: replace async-timeout with asyncio.timeout
Date: Thu, 13 Nov 2025 03:05:48 +0000
Message-ID: <461129.patch.04627e824980@nixpkgs.nixlore.dev>
In-Reply-To: <461129@nixpkgs.nixlore.dev>
References: <461129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461129/commits/04627e8249801daf776cf5616dc6fc134842f084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geocachingapi/default.nix        | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/geocachingapi/default.nix b/pkgs/development/python-modules/geocachingapi/default.nix
index 554df72a7009..d0a67315949c 100644
--- a/pkgs/development/python-modules/geocachingapi/default.nix
+++ b/pkgs/development/python-modules/geocachingapi/default.nix
@@ -4,7 +4,7 @@
   backoff,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  fetchpatch,
   reverse-geocode,
   setuptools-scm,
   yarl,
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "Sholofly";
     repo = "geocachingapi-python";
@@ -24,6 +22,15 @@ buildPythonPackage rec {
     hash = "sha256-zme1jqn3qtoo39zyj4dKxt9M7gypMqJu0bfgY1iYhjs=";
   };
 
+  patches = [
+    # https://github.com/Sholofly/geocachingapi-python/pull/25
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio.timeout.patch";
+      url = "https://github.com/Sholofly/geocachingapi-python/commit/2ba042bc2a6ebb4a494f71821502df4534eeb1a1.patch";
+      hash = "sha256-AtjZJ9tnBeOv76fVIiqY45MeYTzcWvXCtbc6DevH8aM=";
+    })
+  ];
+
   build-system = [ setuptools-scm ];
 
   dependencies = [
