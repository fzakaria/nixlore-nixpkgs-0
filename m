From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.warp-lang: fix unit tests
Date: Fri, 14 Nov 2025 12:01:46 +0000
Message-ID: <461547.patch.248966073fef@nixpkgs.nixlore.dev>
In-Reply-To: <461547@nixpkgs.nixlore.dev>
References: <461547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461547/commits/248966073fefc71db8329eb2c7733b6380c65c30
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/warp-lang/default.nix      | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 5d1fe215090b..414d62197ace 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -223,22 +223,24 @@ buildPythonPackage {
     inherit libmathdx;
 
     # Scripts which provide test packages and implement test logic.
-    testers.unit-tests = writeShellApplication {
-      name = "warp-lang-unit-tests";
-      runtimeInputs = [
+    testers.unit-tests =
+      let
         # Use the references from args
-        (python.withPackages (_: [
+        python' = python.withPackages (_: [
           warp-lang
           jax
           torch
-        ]))
+        ]);
         # Disable paddlepaddle interop tests: malloc(): unaligned tcache chunk detected
         #  (paddlepaddle.override { inherit cudaSupport; })
-      ];
-      text = ''
-        python3 -m warp.tests
-      '';
-    };
+      in
+      writeShellApplication {
+        name = "warp-lang-unit-tests";
+        runtimeInputs = [ python' ];
+        text = ''
+          ${python'}/bin/python3 -m warp.tests
+        '';
+      };
 
     # Tests run within the Nix sandbox.
     tests =
