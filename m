From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fireworks-ai: 0.17.16 -> 0.19.20
Date: Sun, 02 Nov 2025 17:52:16 +0000
Message-ID: <457862.patch.6c95436e45f5@nixpkgs.nixlore.dev>
In-Reply-To: <457862@nixpkgs.nixlore.dev>
References: <457862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457862/commits/6c95436e45f5fb070bab4ad3a6cf66baa024f93f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index a4562fbff573..9fcd5105dfe8 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -9,6 +9,7 @@
   # dependencies
   asyncstdlib-fw,
   betterproto-fw,
+  googleapis-common-protos,
   grpcio,
   grpclib,
   httpx-sse,
@@ -21,6 +22,7 @@
   pydantic,
   python-dateutil,
   rich,
+  toml,
   typing-extensions,
 
   # optional dependencies
@@ -36,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "fireworks-ai";
-  version = "0.17.16";
+  version = "0.19.20";
   pyproject = true;
 
   # no source available
   src = fetchPypi {
     pname = "fireworks_ai";
     inherit version;
-    hash = "sha256-WblcAaYjnzwPS4n5rixNHbHLNGTE3bTPXvQ9lYZ1f9A=";
+    hash = "sha256-zK8lO+vFnMEPPl79QGfqPdemZT7kQdCqAPiCrcXdqYQ=";
   };
 
   build-system = [
@@ -51,12 +53,14 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
+    "attrs"
     "protobuf"
   ];
 
   dependencies = [
     asyncstdlib-fw
     betterproto-fw
+    googleapis-common-protos
     grpcio
     grpclib
     httpx
@@ -70,6 +74,7 @@ buildPythonPackage rec {
     pydantic
     python-dateutil
     rich
+    toml
     typing-extensions
   ];
 
