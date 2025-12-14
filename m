From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] python3Packages.pandas-ta: fix missing src by using fetchurl
Date: Sun, 14 Dec 2025 16:01:04 +0000
Message-ID: <470777.patch.84535c82ca24@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/84535c82ca24851d23d641f92322f09df5bc7be2
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pandas-ta/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-ta/default.nix b/pkgs/development/python-modules/pandas-ta/default.nix
index 1a047254dc49..047e763fc602 100644
--- a/pkgs/development/python-modules/pandas-ta/default.nix
+++ b/pkgs/development/python-modules/pandas-ta/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchurl,
   nix-update-script,
   numpy,
   pandas,
@@ -14,16 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pandas-ta";
-  version = "0.3.14";
+  version = "0.3.14b";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchFromGitHub {
-    owner = "twopirllc";
-    repo = "pandas-ta";
-    tag = version;
-    hash = "sha256-1s4/u0oN596VIJD94Tb0am3P+WGosRv9ihD+OIMdIBE=";
+  src = fetchurl {
+    url = "https://www.pandas-ta.dev/assets/zip/pandas_ta-${version}.tar.gz";
+    hash = "sha256-D6Na7IMdKBXqMLhxaIqNIKdrKIp74tJswAw1zYwJqZM=";
   };
 
   postPatch = ''
