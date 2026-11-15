From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arouteserver: 1.23.2 -> 1.27.0
Date: Sun, 15 Nov 2026 15:17:35 +0000
Message-ID: <588633.patch.459007ba9b62@nixpkgs.nixlore.dev>
In-Reply-To: <588633@nixpkgs.nixlore.dev>
References: <588633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588633/commits/459007ba9b62b5077cc1d77b36557bd36ef0884a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pierky/arouteserver/compare/refs/tags/v1.23.2...v1.27.0

Changelog: https://github.com/pierky/arouteserver/blob/v1.27.0/CHANGES.rst
---
 pkgs/by-name/ar/arouteserver/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arouteserver/package.nix b/pkgs/by-name/ar/arouteserver/package.nix
index 3a5999b6ead6..a692f0621959 100644
--- a/pkgs/by-name/ar/arouteserver/package.nix
+++ b/pkgs/by-name/ar/arouteserver/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "arouteserver";
-  version = "1.23.2";
+  version = "1.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pierky";
     repo = "arouteserver";
     tag = "v${version}";
-    hash = "sha256-qPU1eBEAlF6wcI1KEBtSuf0a+pKsqoCN0mtAPjIr+0c=";
+    hash = "sha256-Z7d/g1Nn8nn48puCm4OpehtfzE44k7mvTej+ERJlVo4=";
   };
 
   postPatch = ''
@@ -53,6 +53,8 @@ python3Packages.buildPythonPackage rec {
   disabledTests = [
     # disable copyright year check of files
     "current_year"
+    # tries to connect to mock.codes/429 over the network
+    "test_peeringdb_429_handling"
   ];
 
   meta = {
