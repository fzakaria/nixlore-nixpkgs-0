From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyrejseplan: remove wheel
Date: Mon, 12 Oct 2026 01:57:14 +0000
Message-ID: <573045.patch.3a8dfd440401@nixpkgs.nixlore.dev>
In-Reply-To: <573045@nixpkgs.nixlore.dev>
References: <573045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573045/commits/3a8dfd440401e47819f762d97881070ce95a2a0c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrejseplan/default.nix         | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyrejseplan/default.nix b/pkgs/development/python-modules/pyrejseplan/default.nix
index 65f7f72b6f93..411e58fff7a3 100644
--- a/pkgs/development/python-modules/pyrejseplan/default.nix
+++ b/pkgs/development/python-modules/pyrejseplan/default.nix
@@ -1,17 +1,16 @@
 {
   lib,
+  aiohttp,
+  build,
   buildPythonPackage,
   fetchFromGitHub,
-  build,
-  setuptools,
-  setuptools-scm,
-  wheel,
-  aiohttp,
   pydantic-xml,
-  requests,
-  urllib3,
   pytest-asyncio,
   pytestCheckHook,
+  requests,
+  setuptools-scm,
+  setuptools,
+  urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -30,7 +29,6 @@ buildPythonPackage (finalAttrs: {
     build
     setuptools
     setuptools-scm
-    wheel
   ];
 
   env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
