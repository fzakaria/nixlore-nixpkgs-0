From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kalshi-python: fix build
Date: Mon, 23 Mar 2026 05:51:22 +0000
Message-ID: <502416.patch.a35d280da9bb@nixpkgs.nixlore.dev>
In-Reply-To: <502416@nixpkgs.nixlore.dev>
References: <502416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502416/commits/a35d280da9bb3e7837a9f33d5ae8d8606e18c29d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kalshi-python/default.nix         | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kalshi-python/default.nix b/pkgs/development/python-modules/kalshi-python/default.nix
index e7317c3e616e..319767309e90 100644
--- a/pkgs/development/python-modules/kalshi-python/default.nix
+++ b/pkgs/development/python-modules/kalshi-python/default.nix
@@ -4,10 +4,14 @@
   fetchPypi,
   setuptools,
   pytestCheckHook,
-  urllib3,
   certifi,
+  cryptography,
+  lazy-imports,
+  pydantic,
   python-dateutil,
   six,
+  typing-extensions,
+  urllib3,
 }:
 
 buildPythonPackage rec {
@@ -22,10 +26,14 @@ buildPythonPackage rec {
   };
 
   dependencies = [
-    urllib3
     certifi
+    cryptography
+    lazy-imports
+    pydantic
     python-dateutil
     six
+    typing-extensions
+    urllib3
   ];
 
   build-system = [ setuptools ];
