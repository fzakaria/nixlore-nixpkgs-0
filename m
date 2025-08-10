From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.supafunc: refactor
Date: Sun, 10 Aug 2025 04:56:06 +0000
Message-ID: <432434.patch.6b1aac25eb54@nixpkgs.nixlore.dev>
In-Reply-To: <432434@nixpkgs.nixlore.dev>
References: <432434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432434/commits/6b1aac25eb54aee91a469b0f9d4b159bcbc6128c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/supafunc/default.nix        | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/supafunc/default.nix b/pkgs/development/python-modules/supafunc/default.nix
index 9d56f63351d9..8dfd5301fb06 100644
--- a/pkgs/development/python-modules/supafunc/default.nix
+++ b/pkgs/development/python-modules/supafunc/default.nix
@@ -2,10 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  httpx,
   poetry-core,
   strenum,
-  httpx,
-  h2,
 }:
 
 buildPythonPackage rec {
@@ -18,23 +17,24 @@ buildPythonPackage rec {
     hash = "sha256-ReTVAIVBZ8JhUVxD96NjMg4KkoEYGC/okyre/d7dtUU=";
   };
 
+  build-system = [ poetry-core ];
+
   dependencies = [
     strenum
     httpx
-    h2
-  ];
+  ]
+  ++ httpx.optional-dependencies.http2;
 
-  build-system = [ poetry-core ];
+  # Tests are not in PyPI package and source is not tagged
+  doCheck = false;
 
   pythonImportsCheck = [ "supafunc" ];
 
-  # tests are not in pypi package
-  doCheck = false;
-
   meta = {
+    description = "Library for Supabase Functions";
     homepage = "https://github.com/supabase/functions-py";
+    changelog = "https://github.com/supabase/functions-py/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    description = "Library for Supabase Functions";
     maintainers = with lib.maintainers; [ siegema ];
   };
 }
