From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dnspython: 2.8.0 -> 2.9.0
Date: Fri, 23 Oct 2026 18:50:28 +0000
Message-ID: <577984.patch.d436275a8c01@nixpkgs.nixlore.dev>
In-Reply-To: <577984@nixpkgs.nixlore.dev>
References: <577984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577984/commits/d436275a8c015cc86f383445cb3a84c55b297ead
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/577788

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/dnspython/default.nix        | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index 6204b0dd25e3..9eece529b0a5 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -6,28 +6,28 @@
   fetchPypi,
   h2,
   httpcore,
-  httpx,
+  httpx2,
   idna,
-  hatchling,
+  uv-build,
   pytestCheckHook,
   trio,
 }:
 
 buildPythonPackage rec {
   pname = "dnspython";
-  version = "2.8.0";
+  version = "2.9.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GB08aZZFLLEYnEBGxhWZuEpahuCZVi/9530mmE/ybQ8=";
+    hash = "sha256-tE3GsY8HqLHFZnahn7/bUglBWwRqnOzihrqvqH/z9/E=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [ uv-build ];
 
   optional-dependencies = {
     doh = [
-      httpx
+      httpx2
       h2
       httpcore
     ];
@@ -37,7 +37,10 @@ buildPythonPackage rec {
     doq = [ aioquic ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    idna
+  ];
 
   disabledTests = [
     # dns.exception.SyntaxError: protocol not found
