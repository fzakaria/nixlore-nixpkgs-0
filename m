From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.streamz: 0.6.4 -> 0.6.5
Date: Mon, 19 Jan 2026 08:51:47 +0000
Message-ID: <481577.patch.8d1abbc3f2f0@nixpkgs.nixlore.dev>
In-Reply-To: <481577@nixpkgs.nixlore.dev>
References: <481577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481577/commits/8d1abbc3f2f00a1b74e8c9477b1c73a35787b67f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-streamz/streamz/compare/0.6.4...0.6.5
---
 .../development/python-modules/streamz/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
index ab03d9ad560e..b9385fe20d10 100644
--- a/pkgs/development/python-modules/streamz/default.nix
+++ b/pkgs/development/python-modules/streamz/default.nix
@@ -7,7 +7,6 @@
   setuptools,
 
   # dependencies
-  six,
   toolz,
   tornado,
   zict,
@@ -18,25 +17,25 @@
   flaky,
   pandas,
   pyarrow,
+  pytest-asyncio,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "streamz";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-streamz";
     repo = "streamz";
-    tag = version;
-    hash = "sha256-lSb3gl+TSIzz4BZzxH8zXu74HvzSntOAoVQUUJKIEvA=";
+    tag = finalAttrs.version;
+    hash = "sha256-OoWFOACrJ8zXJJ1bmRukj04zx+s1Zgg9KqlJooLDRW0=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    six
     toolz
     tornado
     zict
@@ -48,6 +47,7 @@ buildPythonPackage rec {
     flaky
     pandas
     pyarrow
+    pytest-asyncio
     pytestCheckHook
   ];
 
@@ -74,4 +74,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
