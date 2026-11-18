From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.elastic-transport: 8.17.1 -> 9.4.3
Date: Wed, 18 Nov 2026 09:40:30 +0000
Message-ID: <589852.patch.edb32534b542@nixpkgs.nixlore.dev>
In-Reply-To: <589852@nixpkgs.nixlore.dev>
References: <589852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589852/commits/edb32534b542d0e909ea6a4847777a3bae7bea2f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elastic/elastic-transport-python/releases/tag/v9.4.3
---
 .../python-modules/elastic-transport/default.nix  | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-transport/default.nix b/pkgs/development/python-modules/elastic-transport/default.nix
index d31de188f348..07f64eb6f80f 100644
--- a/pkgs/development/python-modules/elastic-transport/default.nix
+++ b/pkgs/development/python-modules/elastic-transport/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   certifi,
   fetchFromGitHub,
-  fetchpatch,
   mock,
   opentelemetry-api,
   opentelemetry-sdk,
@@ -16,35 +15,29 @@
   requests,
   respx,
   setuptools,
+  sniffio,
   trustme,
   urllib3,
 }:
 
 buildPythonPackage rec {
   pname = "elastic-transport";
-  version = "8.17.1";
+  version = "9.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "elastic-transport-python";
     tag = "v${version}";
-    hash = "sha256-LWSvE88wEwMxRi6IZsMkIRP8UTRfImC9QZnuka1oiso=";
+    hash = "sha256-1f42rBLJH/buHop4BfnlbwpQBJ0D5FSDo4ltIrUN+xA=";
   };
 
-  # FIXME: backport fix for pytest-asyncio 1.2.0, as updating this entire ecosystem is painful
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/elastic/elastic-transport-python/commit/d749d0be54821e81979888ff34b1451354548863.patch";
-      hash = "sha256-FrabqeLn3Sr1sg/lWWYsMPd0CZS/6BZYLnaK66T93BQ=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
     urllib3
     certifi
+    sniffio
   ];
 
   nativeCheckInputs = [
