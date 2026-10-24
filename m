From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hishel: 1.3.1 -> 1.4.0
Date: Sat, 24 Oct 2026 19:04:10 +0000
Message-ID: <578433.patch.f71d3660d039@nixpkgs.nixlore.dev>
In-Reply-To: <578433@nixpkgs.nixlore.dev>
References: <578433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578433/commits/f71d3660d039254d1fdee83e6752f37978338ef1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/karpetrosyan/hishel/blob/1.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/hishel/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hishel/default.nix b/pkgs/development/python-modules/hishel/default.nix
index 95c5ae5558e6..3c602fccfa0e 100644
--- a/pkgs/development/python-modules/hishel/default.nix
+++ b/pkgs/development/python-modules/hishel/default.nix
@@ -8,6 +8,7 @@
   hatch-fancy-pypi-readme,
   hatchling,
   httpx,
+  httpx2,
   inline-snapshot,
   msgpack,
   pytest-asyncio,
@@ -22,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "hishel";
-  version = "1.3.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "karpetrosyan";
     repo = "hishel";
     tag = version;
-    hash = "sha256-KVfbWhGpbLGzK3fQOuT+KtBi13z5ZZBP8NOsIIfObMc=";
+    hash = "sha256-55hoTxa8rQB4ZPQQ7dwTk0t3juUU2QJ0bjieXj9+MM4=";
   };
 
   postPatch = ''
@@ -53,6 +54,11 @@ buildPythonPackage rec {
     ];
     requests = [ requests ];
     httpx = [ httpx ];
+    httpx2 = [
+      anyio
+      anysqlite
+      httpx2
+    ];
     fastapi = [ fastapi ];
     redis = [ redis ];
   };
