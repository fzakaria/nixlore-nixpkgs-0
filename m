From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.lacuscore: 1.16.6 -> 1.18.0
Date: Sat, 27 Sep 2025 15:02:05 +0000
Message-ID: <446667.patch.2d52222a470e@nixpkgs.nixlore.dev>
In-Reply-To: <446667@nixpkgs.nixlore.dev>
References: <446667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446667/commits/2d52222a470e1be3a195dc41c96f183b3b32533e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ail-project/LacusCore/releases/tag/v1.18.0
---
 pkgs/development/python-modules/lacuscore/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lacuscore/default.nix b/pkgs/development/python-modules/lacuscore/default.nix
index 3d29e1bdfe01..da4959bdea4d 100644
--- a/pkgs/development/python-modules/lacuscore/default.nix
+++ b/pkgs/development/python-modules/lacuscore/default.nix
@@ -6,6 +6,7 @@
   dnspython,
   eval-type-backport,
   fetchFromGitHub,
+  orjson,
   playwrightcapture,
   poetry-core,
   pydantic,
@@ -17,19 +18,19 @@
 
 buildPythonPackage rec {
   pname = "lacuscore";
-  version = "1.16.6";
+  version = "1.18.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "LacusCore";
     tag = "v${version}";
-    hash = "sha256-LcqGJU+wMKTF1E4asysQPcfURqmgc4WQompPpHEgjb8=";
+    hash = "sha256-+K2zfUGhjQNGIxsh3YHYAH4G3mAoysdpMnscshwl7xI=";
   };
 
   pythonRelaxDeps = [
+    "dnspython"
+    "orjson"
     "pydantic"
     "redis"
     "requests"
@@ -40,6 +41,7 @@ buildPythonPackage rec {
   dependencies = [
     defang
     dnspython
+    orjson
     playwrightcapture
     pydantic
     redis
