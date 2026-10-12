From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/48] python: test package set overrides in build inputs
Date: Mon, 12 Oct 2026 05:03:04 +0000
Message-ID: <573073.patch.8bc4a6dc6138@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/8bc4a6dc6138c9cb8d085851a3626ee85a86e19b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6-Astra xhigh
---
 .../development/interpreters/python/tests.nix | 46 +++++++++++++------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index bd2ded3d4845..8872fa533440 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -207,7 +207,7 @@ let
           '';
 
       extension = self: super: {
-        foobar = super.numpy;
+        foobar = super.six;
       };
       # `pythonInterpreters.pypy39_prebuilt` does not expose an attribute
       # name (is not present in top-level `pkgs`).
@@ -260,33 +260,49 @@ let
 
         test-packageOverrides =
           let
-            myPython =
-              let
-                self = python.override {
-                  packageOverrides = extension;
-                  inherit self;
-                };
-              in
-              self;
+            myPython = python.pythonOnBuildForHost.override {
+              packageOverrides = extension;
+              self = myPython;
+            };
           in
-          assert myPython.pkgs.foobar == myPython.pkgs.numpy;
-          assert myPython.pkgs.python.pkgs.foobar == myPython.pkgs.numpy;
+          assert myPython.pkgs.foobar == myPython.pkgs.six;
+          assert myPython.pkgs.python.pkgs.foobar == myPython.pkgs.six;
           assert
             myPython.pkgs.python.withPackages (ps: with ps; [ foobar ])
-            == myPython.withPackages (ps: with ps; [ numpy ]);
-          myPython.withPackages (ps: with ps; [ foobar ]);
+            == myPython.withPackages (ps: with ps; [ six ]);
+          runCommand "${python.name}-packageOverrides"
+            {
+              nativeBuildInputs = [ (myPython.withPackages (ps: [ ps.foobar ])) ];
+            }
+            ''
+              ${myPython.executable} -c 'import six'
+              touch "$out"
+            '';
         test-overrideScope =
           let
             myPackages = python.pkgs.overrideScope extension;
           in
-          assert myPackages.foobar == myPackages.numpy;
-          assert myPackages.python.pkgs.foobar == myPackages.numpy;
+          assert myPackages.foobar == myPackages.six;
+          assert myPackages.python.pkgs.foobar == myPackages.six;
           myPackages.python.withPackages (
             ps: with ps; [
               foobar
               ps.python.pkgs.foobar
             ]
           );
+
+        with-packages-overrideScope =
+          let
+            myPackages = python.pythonOnBuildForBuild.pkgs.overrideScope extension;
+          in
+          runCommand "${python.name}-with-packages-overrideScope"
+            {
+              nativeBuildInputs = [ (myPackages.python.withPackages (ps: [ ps.foobar ])) ];
+            }
+            ''
+              ${python.executable} -c 'import six'
+              touch "$out"
+            '';
         #
         # Have to skip prebuilt python as it's not present in top-level
         # `pkgs` as an attribute.
