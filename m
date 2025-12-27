From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.duckdb: link duckdb.src instead of substituting dir name
Date: Sat, 27 Dec 2025 17:42:55 +0000
Message-ID: <474603.patch.c607503a74cf@nixpkgs.nixlore.dev>
In-Reply-To: <474603@nixpkgs.nixlore.dev>
References: <474603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474603/commits/c607503a74cf94122230f90c9858058276db4a2d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 pkgs/development/python-modules/duckdb/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index cab0700f3e46..e762586eb953 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -37,10 +37,9 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    # patch cmake to ignore absence of git submodule copy of duckdb
-    substituteInPlace cmake/duckdb_loader.cmake \
-      --replace-fail '"''${CMAKE_CURRENT_SOURCE_DIR}/external/duckdb"' \
-                     '"${duckdb.src}"'
+    # The build depends on a duckdb git submodule
+    rm -r external/duckdb
+    ln -s ${duckdb.src} external/duckdb
 
     # replace pybind11[global] with pybind11
     substituteInPlace pyproject.toml \
