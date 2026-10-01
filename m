From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.starlette: 1.3.1 -> 1.7.0
Date: Thu, 01 Oct 2026 20:47:32 +0000
Message-ID: <569174.patch.91075d523628@nixpkgs.nixlore.dev>
In-Reply-To: <569174@nixpkgs.nixlore.dev>
References: <569174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569174/commits/91075d5236280326354ad790e6465b371c7d6a24
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kludex/starlette/blob/1.7.0/docs/release-notes.md
---
 pkgs/development/python-modules/starlette/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index b2024f5c8496..04a26584a7d0 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -18,6 +18,8 @@
   httpx2,
 
   # tests
+  blockbuster,
+  opentelemetry-sdk,
   pytestCheckHook,
   trio,
 
@@ -27,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "starlette";
-  version = "1.3.1";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kludex";
     repo = "starlette";
     tag = version;
-    hash = "sha256-0eby4cDIU2bPUv+1qSTnZtfo4kkgMDIDYnZ9wp2wtoI=";
+    hash = "sha256-5/gQtC0JbQM7eSQeu2aVJtD63v4LjnbSSC0jF96e958=";
   };
 
   build-system = [ hatchling ];
@@ -51,6 +53,8 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    blockbuster
+    opentelemetry-sdk
     pytestCheckHook
     trio
   ]
