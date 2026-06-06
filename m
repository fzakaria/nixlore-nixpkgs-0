From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.strawberry-graphql: 0.289.2 -> 0.316.0
Date: Sat, 06 Jun 2026 09:13:27 +0000
Message-ID: <528725.patch.4c6d79135e1f@nixpkgs.nixlore.dev>
In-Reply-To: <528725@nixpkgs.nixlore.dev>
References: <528725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528725/commits/4c6d79135e1fcc1d81769410d11c42e2110ebe53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/strawberry-graphql/strawberry/blob/0.316.0/CHANGELOG.md
---
 .../strawberry-graphql/default.nix             | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 8e0e164918e8..7a51e9782a7f 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -13,12 +13,13 @@
   fetchFromGitHub,
   flask,
   freezegun,
+  graphlib-backport,
   graphql-core,
   inline-snapshot,
   libcst,
   opentelemetry-api,
   opentelemetry-sdk,
-  poetry-core,
+  protobuf,
   pydantic,
   pygments,
   pyinstrument,
@@ -33,33 +34,35 @@
   python-dateutil,
   python-multipart,
   rich,
-  sanic,
   sanic-testing,
+  sanic,
   starlette,
+  typer,
   typing-extensions,
+  uv-build,
   uvicorn,
-  typer,
-  graphlib-backport,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "strawberry-graphql";
-  version = "0.289.2";
+  version = "0.316.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry";
     tag = finalAttrs.version;
-    hash = "sha256-eiIyAYId5MHKWmn87Cj/TCNN4YU5KkAWMEMhoMIR8xM=";
+    hash = "sha256-z9ZqIW0DD5/o2nuHqEjcjIaaHMMiT6jRoFddroSPP24=";
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11,<0.12" "uv_build"
     substituteInPlace pyproject.toml \
       --replace-fail "--emoji" ""
   '';
 
-  build-system = [ poetry-core ];
+  build-system = [ uv-build ];
 
   dependencies = [
     cross-web
@@ -77,6 +80,7 @@ buildPythonPackage (finalAttrs: {
       starlette
       python-multipart
     ];
+    apollo-federation = [ protobuf ];
     debug = [
       rich
       libcst
