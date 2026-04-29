From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python2Packages.buildPythonPackage: preserve disabled after <pkg>.overrideAttrs
Date: Wed, 29 Apr 2026 21:13:38 +0000
Message-ID: <514861.patch.69284669d042@nixpkgs.nixlore.dev>
In-Reply-To: <514861@nixpkgs.nixlore.dev>
References: <514861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514861/commits/69284669d04271d386bf30e65531f8f5073efa51
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit bb3a41f312d0
("buildPython*: fix the disabled functionality for overrideAttrs-")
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
