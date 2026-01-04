From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python2Packages.buildPythonPackage: preserve disabled after <pkg>.overrideAttrs
Date: Sun, 04 Jan 2026 20:57:37 +0000
Message-ID: <476950.patch.30a2aa18dd9e@nixpkgs.nixlore.dev>
In-Reply-To: <476950@nixpkgs.nixlore.dev>
References: <476950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476950/commits/30a2aa18dd9e9e3901bab6171b4f87a99bd50fef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit bb3a41f312d0
("buildPython*: fix the disabled functionality for overrideAttrs-")

(cherry picked from commit e05bc0af963bc1c440374d73a35c0a252a60a1bf)
---
 .../python/python2/mk-python-derivation.nix     | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 46208f29d480..0b592af4d90a 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -301,7 +301,18 @@ let
       }
     )
   );
+
+  # Workaround to make the `lib.extendDerivation`-based disabled functionality
+  # respect `<pkg>.overrideAttrs`
+  # It doesn't cover `<pkg>.<output>.overrideAttrs`.
+  disablePythonPackage =
+    drv:
+    lib.extendDerivation (
+      drv.disabled
+      -> throw "${lib.removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
+    ) { } drv
+    // {
+      overrideAttrs = fdrv: disablePythonPackage (drv.overrideAttrs fdrv);
+    };
 in
-lib.extendDerivation (
-  disabled -> throw "${name} not supported for interpreter ${python.executable}"
-) { } self
+disablePythonPackage self
