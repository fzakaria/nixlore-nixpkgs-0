From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] overturemaps: 0.18.0 -> 0.19.0
Date: Wed, 11 Feb 2026 02:08:26 +0000
Message-ID: <489281.patch.4d082c7db04c@nixpkgs.nixlore.dev>
In-Reply-To: <489281@nixpkgs.nixlore.dev>
References: <489281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489281/commits/4d082c7db04cae6c0e595cddbc0444a65fd2b78b
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overturemaps/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
index 1ebab5ccd797..2b84d362553b 100644
--- a/pkgs/by-name/ov/overturemaps/package.nix
+++ b/pkgs/by-name/ov/overturemaps/package.nix
@@ -6,22 +6,28 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "overturemaps";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-D2WAeuwT0ujr30YiWlMuIM3oFohTrOBKdSlW6AL9BrA=";
+    hash = "sha256-y91x+S6YKBldy7OWIXCJQ5HuR3KrFRdfBkfMmkaeXy8=";
   };
 
-  build-system = with python3Packages; [ poetry-core ];
+  nativeBuildInputs = with python3Packages; [
+    hatchling
+  ];
 
   dependencies = with python3Packages; [
     click
+    geopandas
+    numpy
     pyarrow
     shapely
   ];
 
+  pythonImportsCheck = [ "overturemaps" ];
+
   meta = {
     description = "Official command-line tool of the Overture Maps Foundation";
     homepage = "https://overturemaps.org/";
