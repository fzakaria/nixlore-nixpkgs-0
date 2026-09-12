From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.plastexdepgraph: fix version
Date: Sat, 12 Sep 2026 10:09:42 +0000
Message-ID: <562546.patch.03790fdf56ae@nixpkgs.nixlore.dev>
In-Reply-To: <562546@nixpkgs.nixlore.dev>
References: <562546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562546/commits/03790fdf56ae7db37fa59e76c932b6ced1581891
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/plastexdepgraph/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/plastexdepgraph/default.nix b/pkgs/development/python-modules/plastexdepgraph/default.nix
index 7b98cb0de1e2..b40cc41e0716 100644
--- a/pkgs/development/python-modules/plastexdepgraph/default.nix
+++ b/pkgs/development/python-modules/plastexdepgraph/default.nix
@@ -10,7 +10,8 @@
   pygraphviz,
   plasTeX,
 }:
-buildPythonPackage {
+
+buildPythonPackage rec {
   pname = "plastexdepgraph";
   version = "0.0.5";
   pyproject = true;
@@ -18,8 +19,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     repo = "plastexdepgraph";
     owner = "PatrickMassot";
-    rev = "0.0.4";
-    hash = "sha256-Q13uYYZe1QgZHS4Nj8ugr+Fmhva98ttJj3AlXTK6XDw=";
+    tag = version;
+    hash = "sha256-GOTQmcWrmEZ2DkAMcE1ZknLOyVorGC87+qhO8jxcGJ4=";
   };
 
   build-system = [ setuptools ];
