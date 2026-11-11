From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] python3Packages.llm-mistral: 0.15 -> 0.16
Date: Wed, 11 Nov 2026 00:14:11 +0000
Message-ID: <586490.patch.a2e63a4a774b@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/a2e63a4a774b9676ab0e34299f412a698d4dc57d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-mistral/default.nix         | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/llm-mistral/default.nix b/pkgs/development/python-modules/llm-mistral/default.nix
index b0b5cd1649de..8f7494169260 100644
--- a/pkgs/development/python-modules/llm-mistral/default.nix
+++ b/pkgs/development/python-modules/llm-mistral/default.nix
@@ -3,26 +3,25 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  httpx,
-  httpx-sse,
+  httpx2-pytest,
   llm,
   llm-mistral,
+  mistralai,
   pytestCheckHook,
   pytest-asyncio,
-  pytest-httpx,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "llm-mistral";
-  version = "0.15";
+  version = "0.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-mistral";
     tag = version;
-    hash = "sha256-4ajvsq0sm3/vdiHUuNxHsHKdX58VNNpHIwhWI0ws+08=";
+    hash = "sha256-I625+DNJxsqRzCGxb069d/AAqDxz49w7ifQPUx25ktA=";
   };
 
   build-system = [
@@ -30,15 +29,14 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    httpx
-    httpx-sse
     llm
+    mistralai
   ];
 
   nativeCheckInputs = [
+    httpx2-pytest
     pytestCheckHook
     pytest-asyncio
-    pytest-httpx
     writableTmpDirAsHomeHook
   ];
 
