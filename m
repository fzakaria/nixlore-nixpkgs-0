From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.geoarrow-pandas: add a missing dependency and mark as broken
Date: Mon, 29 Sep 2025 14:09:10 +0000
Message-ID: <447186.patch.364b6bbd9917@nixpkgs.nixlore.dev>
In-Reply-To: <447186@nixpkgs.nixlore.dev>
References: <447186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447186/commits/364b6bbd9917d93d3736c193776c0e10f8a43768
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoarrow-pandas/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/geoarrow-pandas/default.nix b/pkgs/development/python-modules/geoarrow-pandas/default.nix
index 3ade7c417748..13ce64540391 100644
--- a/pkgs/development/python-modules/geoarrow-pandas/default.nix
+++ b/pkgs/development/python-modules/geoarrow-pandas/default.nix
@@ -7,6 +7,7 @@
   pandas,
   pyarrow,
   geoarrow-pyarrow,
+  geoarrow-types,
   setuptools-scm,
 }:
 buildPythonPackage rec {
@@ -31,6 +32,7 @@ buildPythonPackage rec {
 
   dependencies = [
     geoarrow-pyarrow
+    geoarrow-types
     pandas
     pyarrow
   ];
@@ -49,5 +51,9 @@ buildPythonPackage rec {
       cpcloud
     ];
     teams = [ lib.teams.geospatial ];
+    # its removal upstream is in question
+    # https://github.com/geoarrow/geoarrow-python/issues/75
+    # please unbreak it if the author decides to release a new version
+    broken = true;
   };
 }
