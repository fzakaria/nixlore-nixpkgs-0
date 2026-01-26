From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bokeh-sampledata: fetch from GitHub
Date: Mon, 26 Jan 2026 20:56:36 +0000
Message-ID: <484147.patch.bed6b21f30aa@nixpkgs.nixlore.dev>
In-Reply-To: <484147@nixpkgs.nixlore.dev>
References: <484147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484147/commits/bed6b21f30aa5ea7d00a12a96acb5fd7fc1f4404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bokeh-sampledata/default.nix       | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh-sampledata/default.nix b/pkgs/development/python-modules/bokeh-sampledata/default.nix
index aed05725d247..af783a160c94 100644
--- a/pkgs/development/python-modules/bokeh-sampledata/default.nix
+++ b/pkgs/development/python-modules/bokeh-sampledata/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -16,10 +16,11 @@ buildPythonPackage rec {
   version = "2025.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "bokeh_sampledata";
-    inherit version;
-    hash = "sha256-a4dK9bh45w8WEzaVrAfhXeOGQvqfrf33I/fUIzOWevQ=";
+  src = fetchFromGitHub {
+    owner = "bokeh";
+    repo = "bokeh_sampledata";
+    tag = version;
+    hash = "sha256-gAiiNm9t+4z0aFO6pr8FfYGF04pO7u6Wjsbou+I2blk=";
   };
 
   postPatch = ''
