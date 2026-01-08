From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.huey: modernize
Date: Thu, 08 Jan 2026 10:58:47 +0000
Message-ID: <478039.patch.4180f1b93702@nixpkgs.nixlore.dev>
In-Reply-To: <478039@nixpkgs.nixlore.dev>
References: <478039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478039/commits/4180f1b93702d5ebbb59b372645e95b79d8267a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/huey/default.nix           | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/huey/default.nix b/pkgs/development/python-modules/huey/default.nix
index 7a2f3f87f310..57a2ded366c0 100644
--- a/pkgs/development/python-modules/huey/default.nix
+++ b/pkgs/development/python-modules/huey/default.nix
@@ -3,38 +3,35 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  wheel,
   redis,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "huey";
   version = "2.6.0";
-
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coleifer";
     repo = "huey";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-vXp8xISf8g1VjIus/Xr4wKFFaVg5x4CXgP8IUUKYl+o=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ redis ];
+  dependencies = [ redis ];
 
   # connects to redis
   doCheck = false;
 
+  pythonImportsCheck = [ "huey" ];
+
   meta = {
-    changelog = "https://github.com/coleifer/huey/blob/${src.tag}/CHANGELOG.md";
-    description = "Little task queue for python";
+    description = "Module to queue tasks";
     homepage = "https://github.com/coleifer/huey";
+    changelog = "https://github.com/coleifer/huey/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
