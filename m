From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyperf: modernize
Date: Wed, 11 Nov 2026 05:49:01 +0000
Message-ID: <586571.patch.e89e5899fb91@nixpkgs.nixlore.dev>
In-Reply-To: <586571@nixpkgs.nixlore.dev>
References: <586571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586571/commits/e89e5899fb91d5339e55dcf21bddef91a2bbe7fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyperf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
index c14a5fa9a45f..e7a86bc8e480 100644
--- a/pkgs/development/python-modules/pyperf/default.nix
+++ b/pkgs/development/python-modules/pyperf/default.nix
@@ -18,9 +18,9 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-5TgTotl9xaiXYM9mDb0bahQlWPy20ys1KcimstA9vfg=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ psutil ];
+  dependencies = [ psutil ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
@@ -33,10 +33,10 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python module to generate and modify perf";
-    mainProgram = "pyperf";
     homepage = "https://pyperf.readthedocs.io/";
     changelog = "https://github.com/psf/pyperf/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
+    mainProgram = "pyperf";
   };
 })
