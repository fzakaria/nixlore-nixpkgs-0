From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.drf-spectacular: 0.28.0 -> 0.29.0
Date: Thu, 11 Dec 2025 00:10:18 +0000
Message-ID: <469753.patch.4ace7d2938e7@nixpkgs.nixlore.dev>
In-Reply-To: <469753@nixpkgs.nixlore.dev>
References: <469753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469753/commits/4ace7d2938e72cfeb7f4b0efc6380140b75c2b37
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tfranzel/drf-spectacular/releases/tag/0.29.0
---
 .../drf-spectacular/default.nix               | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/drf-spectacular/default.nix b/pkgs/development/python-modules/drf-spectacular/default.nix
index 9e96aefcb664..a66e2050af80 100644
--- a/pkgs/development/python-modules/drf-spectacular/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular/default.nix
@@ -32,31 +32,16 @@
 
 buildPythonPackage rec {
   pname = "drf-spectacular";
-  version = "0.28.0";
+  version = "0.29.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "tfranzel";
     repo = "drf-spectacular";
     tag = version;
-    hash = "sha256-+RXcCpsNAoGxK/taEf7+7QUDrHydvy5fIdBuEXi63DQ=";
+    hash = "sha256-7Eq0Z/BR/tvGS6RRRoy3jOyBQkc58QETHWy47S6tSD8=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/tfranzel/drf-spectacular/pull/1090
-      url = "https://github.com/tfranzel/drf-spectacular/commit/8db4c2458f8403c53db0db352dd94057d285814b.patch";
-      hash = "sha256-Ue5y7IB4ie+9CEineMBgMMCLGiF4zqmn60TJvKsV1h0=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace tests/conftest.py \
-      --replace-fail "'allauth.account'," "'allauth.account', 'allauth.socialaccount',"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
