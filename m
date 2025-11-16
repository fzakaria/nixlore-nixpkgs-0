From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.types-html5lib: 1.1.11.20251014 -> 1.1.11.20251115
Date: Sun, 16 Nov 2025 22:11:12 +0000
Message-ID: <462398.patch.e5c39f2b722a@nixpkgs.nixlore.dev>
In-Reply-To: <462398@nixpkgs.nixlore.dev>
References: <462398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462398/commits/e5c39f2b722a245611123a9f685e2666a19b7bbb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-html5lib/default.nix            | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/types-html5lib/default.nix b/pkgs/development/python-modules/types-html5lib/default.nix
index fe97669f03fd..d8fae7e6ae16 100644
--- a/pkgs/development/python-modules/types-html5lib/default.nix
+++ b/pkgs/development/python-modules/types-html5lib/default.nix
@@ -3,20 +3,23 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  types-webencodings,
 }:
 
 buildPythonPackage rec {
   pname = "types-html5lib";
-  version = "1.1.11.20251014";
+  version = "1.1.11.20251115";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_html5lib";
     inherit version;
-    hash = "sha256-zGKNYm4BEaJCamT18GHs/RE5WLaf9rPcDqrtI0e6lFU=";
+    hash = "sha256-pLZmoG5JbXsqlInckgbwmiSfq3xihlrGAkzsJGKLFdM=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
+
+  dependencies = [ types-webencodings ];
 
   # Module has no tests
   doCheck = false;
