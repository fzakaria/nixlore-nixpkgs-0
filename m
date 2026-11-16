From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primer3-py: 2.3.1 -> 2.4.0
Date: Mon, 16 Nov 2026 09:22:32 +0000
Message-ID: <588940.patch.cc9ea8d3af7b@nixpkgs.nixlore.dev>
In-Reply-To: <588940@nixpkgs.nixlore.dev>
References: <588940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588940/commits/cc9ea8d3af7b8dccde773737cabec4af446c68bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/libnano/primer3-py/blob/v2.4.0/CHANGES
---
 pkgs/development/python-modules/primer3-py/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/primer3-py/default.nix b/pkgs/development/python-modules/primer3-py/default.nix
index 55e04244be4e..a93f40a8e637 100644
--- a/pkgs/development/python-modules/primer3-py/default.nix
+++ b/pkgs/development/python-modules/primer3-py/default.nix
@@ -13,18 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "primer3-py";
-  version = "2.3.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "libnano";
     repo = "primer3-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FOHm7cwTHSR5rN+vavuMLCJREEGXrLqAMhKmHiCZuLM=";
+    hash = "sha256-gDsdF+/WtAUU0aexkNucADx4xODMgtaiURNP2DskiM0=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "Cython~=3.1.0" "cython"
+    substituteInPlace pyproject.toml \
+      --replace-fail "Cython~=3.3.0" "cython"
   '';
 
   build-system = [
