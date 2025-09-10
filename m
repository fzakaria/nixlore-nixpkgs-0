From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.soxr: 0.5.0.post1 -> 1.0.0
Date: Wed, 10 Sep 2025 02:58:11 +0000
Message-ID: <441651.patch.4b39b17d9dcc@nixpkgs.nixlore.dev>
In-Reply-To: <441651@nixpkgs.nixlore.dev>
References: <441651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441651/commits/4b39b17d9dcce727917440b9399f1cc834ca060d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dofuuz/python-soxr/releases/tag/v1.0.0
---
 pkgs/development/python-modules/soxr/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/soxr/default.nix b/pkgs/development/python-modules/soxr/default.nix
index 202c800e1b9f..d40716efda38 100644
--- a/pkgs/development/python-modules/soxr/default.nix
+++ b/pkgs/development/python-modules/soxr/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
-  stdenv,
 
   # build-system
   cmake,
@@ -26,15 +25,14 @@
 
 buildPythonPackage rec {
   pname = "soxr";
-  version = "0.5.0.post1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dofuuz";
     repo = "python-soxr";
     tag = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-Fpayc+MOpDUCdpoyJaIqSbMzuO0jYb6UN5ARFaxxOHk=";
+    hash = "sha256-8NVQD1LamIRe77bKEs8YqHXeXifdMJpQUedmeiBRHSI=";
   };
 
   patches = [ ./cmake-nanobind.patch ];
@@ -69,6 +67,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
+    changelog = "https://github.com/dofuuz/python-soxr/releases/tag/${src.tag}";
     description = "High quality, one-dimensional sample-rate conversion library";
     homepage = "https://github.com/dofuuz/python-soxr/tree/main";
     license = licenses.lgpl21Plus;
