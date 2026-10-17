From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.microsoft-kiota-http: 1.14.3 -> 1.14.4
Date: Sat, 17 Oct 2026 21:43:45 +0000
Message-ID: <575413.patch.7f150e7113b4@nixpkgs.nixlore.dev>
In-Reply-To: <575413@nixpkgs.nixlore.dev>
References: <575413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575413/commits/7f150e7113b427a8a336347629bff0330ff1d875
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/microsoft/kiota-python/releases/tag/microsoft-kiota-http-v1.14.4
---
 .../python-modules/microsoft-kiota-http/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-http/default.nix b/pkgs/development/python-modules/microsoft-kiota-http/default.nix
index 62b191db3b1d..efb7525f9439 100644
--- a/pkgs/development/python-modules/microsoft-kiota-http/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-http/default.nix
@@ -5,6 +5,7 @@
   flit-core,
   httpx,
   microsoft-kiota-abstractions,
+  mypy,
   opentelemetry-api,
   opentelemetry-sdk,
   pytest-asyncio,
@@ -16,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "microsoft-kiota-http";
-  version = "1.14.3";
+  version = "1.14.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "kiota-python";
     tag = "microsoft-kiota-http-v${finalAttrs.version}";
-    hash = "sha256-D1wfzkg4VdqH27fUuOlbl/tGPr18a41feNI0PpX1zMM=";
+    hash = "sha256-8DGTZ/PeUplRJw3rsKpxd6/vl+edv2vb/TOw3lIXrko=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/http/httpx/";
@@ -39,6 +40,7 @@ buildPythonPackage (finalAttrs: {
   ++ httpx.optional-dependencies.http2;
 
   nativeCheckInputs = [
+    mypy
     pytest-asyncio
     pytest-mock
     pytestCheckHook
