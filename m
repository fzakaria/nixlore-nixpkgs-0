From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geoparquet: fix build
Date: Tue, 28 Jul 2026 12:51:23 +0000
Message-ID: <546662.patch.fe87195f0406@nixpkgs.nixlore.dev>
In-Reply-To: <546662@nixpkgs.nixlore.dev>
References: <546662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546662/commits/fe87195f04063511f0af3cd1076992893ce355e3
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoparquet/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/geoparquet/default.nix b/pkgs/development/python-modules/geoparquet/default.nix
index d4b54610c506..a827d8a00bfe 100644
--- a/pkgs/development/python-modules/geoparquet/default.nix
+++ b/pkgs/development/python-modules/geoparquet/default.nix
@@ -11,7 +11,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "geoparquet";
   version = "0.7.5";
   pyproject = true;
@@ -23,6 +23,11 @@ buildPythonPackage {
     hash = "sha256-WGZfDQh7Abh83n8jsCGr41IlKKq7QVDlauuWi20llh8=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="0.0.3"' 'version="${version}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
