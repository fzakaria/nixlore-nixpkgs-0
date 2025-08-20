From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] buildGoModule: add test for buildTestBinaries
Date: Wed, 20 Aug 2025 18:38:28 +0000
Message-ID: <435351.patch.1d2563835a20@nixpkgs.nixlore.dev>
In-Reply-To: <435351@nixpkgs.nixlore.dev>
References: <435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435351/commits/1d2563835a20392a2b867de6cfe8c1a176c6dc53
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/build-support/go/tests.nix               |  9 +++++
 .../go/tests/build-test-binaries/go.mod       |  3 ++
 .../go/tests/build-test-binaries/main_test.go |  7 ++++
 .../go/tests/build-test-binaries/package.nix  | 34 +++++++++++++++++++
 pkgs/test/default.nix                         |  2 ++
 5 files changed, 55 insertions(+)
 create mode 100644 pkgs/build-support/go/tests.nix
 create mode 100644 pkgs/build-support/go/tests/build-test-binaries/go.mod
 create mode 100644 pkgs/build-support/go/tests/build-test-binaries/main_test.go
 create mode 100644 pkgs/build-support/go/tests/build-test-binaries/package.nix

diff --git a/pkgs/build-support/go/tests.nix b/pkgs/build-support/go/tests.nix
new file mode 100644
index 000000000000..8966fe927aea
--- /dev/null
+++ b/pkgs/build-support/go/tests.nix
@@ -0,0 +1,9 @@
+{
+  lib,
+  callPackage,
+}:
+
+lib.packagesFromDirectoryRecursive {
+  inherit callPackage;
+  directory = ./tests;
+}
diff --git a/pkgs/build-support/go/tests/build-test-binaries/go.mod b/pkgs/build-support/go/tests/build-test-binaries/go.mod
new file mode 100644
index 000000000000..26cef8bdf8fc
--- /dev/null
+++ b/pkgs/build-support/go/tests/build-test-binaries/go.mod
@@ -0,0 +1,3 @@
+module build-test-binaries
+
+go 1.24
diff --git a/pkgs/build-support/go/tests/build-test-binaries/main_test.go b/pkgs/build-support/go/tests/build-test-binaries/main_test.go
new file mode 100644
index 000000000000..29378df53b02
--- /dev/null
+++ b/pkgs/build-support/go/tests/build-test-binaries/main_test.go
@@ -0,0 +1,7 @@
+package main
+
+import "testing"
+
+func TestHelloFromTest(t *testing.T) {
+	t.Log("Hello from test")
+}
diff --git a/pkgs/build-support/go/tests/build-test-binaries/package.nix b/pkgs/build-support/go/tests/build-test-binaries/package.nix
new file mode 100644
index 000000000000..761d793233bd
--- /dev/null
+++ b/pkgs/build-support/go/tests/build-test-binaries/package.nix
@@ -0,0 +1,34 @@
+{
+  buildGoModule,
+  runCommandCC,
+}:
+
+let
+  testPackage = buildGoModule {
+    name = "build-test-binaries";
+    src = ./.;
+    vendorHash = null;
+    buildTestBinaries = true;
+  };
+in
+
+runCommandCC "build-test-binaries-check"
+  {
+    nativeBuildInputs = [ testPackage ];
+    passthru = { inherit testPackage; };
+  }
+  ''
+    fail() {
+      echo "Test failed: $1" >&2
+      exit 1
+    }
+
+    command -v build-test-binaries.test ||
+      fail "build-test-binaries.test not found in PATH"
+
+    build-test-binaries.test -test.v | tee $out ||
+      fail "build-test-binaries.test failed"
+
+    grep -q "Hello from test" $out ||
+      fail "Output does not contain expected string"
+  ''
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index fe6f9eb43852..7636498fff79 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -148,6 +148,8 @@ with pkgs;
 
   php = recurseIntoAttrs (callPackages ./php { });
 
+  go = recurseIntoAttrs (callPackage ../build-support/go/tests.nix { });
+
   pkg-config = recurseIntoAttrs (callPackage ../top-level/pkg-config/tests.nix { }) // {
     __recurseIntoDerivationForReleaseJobs = true;
   };
