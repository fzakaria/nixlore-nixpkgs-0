From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.restfly: 1.5.1 -> 2.0.3
Date: Wed, 26 Aug 2026 12:39:57 +0000
Message-ID: <556725.patch.49deaca93f4a@nixpkgs.nixlore.dev>
In-Reply-To: <556725@nixpkgs.nixlore.dev>
References: <556725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556725/commits/49deaca93f4a6c8207fc936d0768e105dd2d2767
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stevemcgrath/restfly/compare/1.5.1...2.0.3

Changelog: https://github.com/librestfly/restfly/blob/2.0.3/CHANGELOG.md
---
 .../python-modules/restfly/default.nix        | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/restfly/default.nix b/pkgs/development/python-modules/restfly/default.nix
index cd9be88cdd89..92c23cdf67a8 100644
--- a/pkgs/development/python-modules/restfly/default.nix
+++ b/pkgs/development/python-modules/restfly/default.nix
@@ -1,43 +1,45 @@
 {
   lib,
-  arrow,
   buildPythonPackage,
   fetchFromGitHub,
+  httpx,
+  pydantic-xml,
+  pydantic,
+  pytest-asyncio,
   pytest-cov-stub,
   pytest-datafiles,
+  pytest-httpx,
   pytest-vcr,
   pytestCheckHook,
-  python-box,
-  requests,
   responses,
   setuptools,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "restfly";
-  version = "1.5.1";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stevemcgrath";
     repo = "restfly";
     tag = version;
-    hash = "sha256-hHNsOFu2b4sb9zbdWVTwoU1HShLFqC+Q9/PJcEqu7Hg=";
+    hash = "sha256-RE1k0orzDAqGSRfGaMrZ2gKXKVYt/lIYm+fn5HP3POA=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    arrow
-    python-box
-    requests
-    typing-extensions
+    httpx
+    pydantic
+    pydantic-xml
   ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytest-cov-stub
     pytest-datafiles
+    pytest-httpx
     pytest-vcr
     pytestCheckHook
     responses
