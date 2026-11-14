From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gato: 1.6 -> 1.7
Date: Sat, 14 Nov 2026 11:10:24 +0000
Message-ID: <588084.patch.44ef50fd9934@nixpkgs.nixlore.dev>
In-Reply-To: <588084@nixpkgs.nixlore.dev>
References: <588084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588084/commits/44ef50fd9934bbd0a85f43403ea3bd58f4f47422
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/praetorian-inc/gato/releases/tag/1.7
---
 pkgs/by-name/ga/gato/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ga/gato/package.nix b/pkgs/by-name/ga/gato/package.nix
index 2e446f9de4ea..b3ade3e31860 100644
--- a/pkgs/by-name/ga/gato/package.nix
+++ b/pkgs/by-name/ga/gato/package.nix
@@ -7,27 +7,27 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gato";
-  version = "1.6";
+  version = "1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "gato";
     tag = finalAttrs.version;
-    hash = "sha256-vXQFgP0KDWo1VWe7tMGCB2yEYlr/1KMXsiNupBVLBqc=";
+    hash = "sha256-h0MKEUH0INC227Z0APg4MU1U/b71MmtyUHtIVB+QcCA=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-    wheel
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     colorama
     cryptography
     packaging
+    py7zr
     pyyaml
+    rarfile
     requests
+    tqdm
   ];
 
   nativeCheckInputs = with python3.pkgs; [
