From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymc: 5.25.1 -> 5.26.0
Date: Fri, 17 Oct 2025 09:23:56 +0000
Message-ID: <452872.patch.ee70e4d0a091@nixpkgs.nixlore.dev>
In-Reply-To: <452872@nixpkgs.nixlore.dev>
References: <452872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452872/commits/ee70e4d0a0913e300d5b69a9dc966f227b1918a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/v5.25.1...v5.26.0

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v5.26.0
---
 pkgs/development/python-modules/pymc/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index 836ee2f3f183..e773b843a894 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
 
   # build-system
   setuptools,
@@ -23,26 +22,16 @@
 
 buildPythonPackage rec {
   pname = "pymc";
-  version = "5.25.1";
+  version = "5.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${version}";
-    hash = "sha256-zh6FsCEviuyqapguTrUDsWKq70ef0IKRhnn2dkgQ/KA=";
+    hash = "sha256-RN/7xO8aq8mWW2/48Ve1KTq3q1GWMZpMxv8w6yco/GE=";
   };
 
-  patches = [
-    # TODO: remove at next release
-    # https://github.com/pymc-devs/pytensor/pull/1471
-    (fetchpatch2 {
-      name = "pytensor-2-32-compat";
-      url = "https://github.com/pymc-devs/pymc/commit/59176b6adda88971e546a0cf93ca04424af5197f.patch";
-      hash = "sha256-jkDwlKwxbn9DwpkxEbSXk/kbGjT/Xu8bsZHFBWYpMgA=";
-    })
-  ];
-
   build-system = [
     setuptools
     versioneer
