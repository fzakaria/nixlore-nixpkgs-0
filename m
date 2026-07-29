From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geoparquet: fix build
Date: Wed, 29 Jul 2026 08:48:21 +0000
Message-ID: <547013.patch.86063f75a990@nixpkgs.nixlore.dev>
In-Reply-To: <547013@nixpkgs.nixlore.dev>
References: <547013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547013/commits/86063f75a990fcefda009a9cfec070556493b597
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe87195f04063511f0af3cd1076992893ce355e3)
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
