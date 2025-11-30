From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pretalx.plugins.pages: 1.7.0 -> 1.7.0-unstable-2025-10-10
Date: Sun, 30 Nov 2025 21:36:19 +0000
Message-ID: <466668.patch.7bfaae19b171@nixpkgs.nixlore.dev>
In-Reply-To: <466668@nixpkgs.nixlore.dev>
References: <466668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466668/commits/7bfaae19b1711a92c3337d82656b838db96ea1fa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9149eb886a1b1dfde142762bee242a490d91d83f)
---
 pkgs/by-name/pr/pretalx/plugins/pages.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/pages.nix b/pkgs/by-name/pr/pretalx/plugins/pages.nix
index 6df8a7472148..20ac7ccbae9d 100644
--- a/pkgs/by-name/pr/pretalx/plugins/pages.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/pages.nix
@@ -1,20 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "pretalx-pages";
-  version = "1.7.0";
+  version = "1.7.0-unstable-2025-10-10";
   pyproject = true;
 
-  # TODO: https://github.com/pretalx/pretalx-pages/issues/6
-  src = fetchPypi {
-    pname = "pretalx_pages";
-    inherit version;
-    hash = "sha256-XFZS0FUzouZzVh9AADK5dnezFZiAWoBihD4C184+690=";
+  src = fetchFromGitHub {
+    owner = "pretalx";
+    repo = "pretalx-pages";
+    rev = "58cfe9b227a5cf5597c30285500546d2d3d84b8a";
+    hash = "sha256-kfGdb7vcUvK4yXqJd1XftTNWPLvjE4zrZSy4xgrmkMg=";
   };
 
   build-system = [ setuptools ];
