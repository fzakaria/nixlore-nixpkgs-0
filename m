From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dazl: fix build
Date: Mon, 23 Mar 2026 06:01:59 +0000
Message-ID: <502422.patch.72f2f67890e8@nixpkgs.nixlore.dev>
In-Reply-To: <502422@nixpkgs.nixlore.dev>
References: <502422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502422/commits/72f2f67890e80da9f048dea2ec3d9e5446bed9f9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dazl/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/dazl/default.nix b/pkgs/development/python-modules/dazl/default.nix
index b27fabd3b3f7..cc980dc937a7 100644
--- a/pkgs/development/python-modules/dazl/default.nix
+++ b/pkgs/development/python-modules/dazl/default.nix
@@ -3,6 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
+  attrs,
+  httpx,
+  python-dateutil,
   googleapis-common-protos,
   grpcio,
   protobuf,
@@ -28,11 +31,15 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "grpcio"
+    "httpx"
   ];
 
   build-system = [ poetry-core ];
 
   dependencies = [
+    attrs
+    httpx
+    python-dateutil
     googleapis-common-protos
     grpcio
     protobuf
