From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.rocksdict: fix maturinBuildFlags
Date: Tue, 18 Aug 2026 19:12:50 +0000
Message-ID: <554025.patch.74a8917dfb88@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/74a8917dfb888c5ac44af3025d8dcdbff50e3531
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/rocksdict/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/rocksdict/default.nix b/pkgs/development/python-modules/rocksdict/default.nix
index e235785e3b85..894930838754 100644
--- a/pkgs/development/python-modules/rocksdict/default.nix
+++ b/pkgs/development/python-modules/rocksdict/default.nix
@@ -46,17 +46,15 @@ buildPythonPackage (finalAttrs: {
     # Disable all default features to get rid of "lto"
     "--no-default-features"
     # Manually re-enable bindgen-runtime
-    "--features bindgen-runtime"
+    "--features"
+    "bindgen-runtime"
   ];
 
   pythonImportsCheck = [ "rocksdict" ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-  enabledTestPaths = [
-    "test"
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "test" ];
 
   # Trace/BPT Trap 5 calling `pytest` on darwin.
   doCheck = !stdenv.hostPlatform.isDarwin;
