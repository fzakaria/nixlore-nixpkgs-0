From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clickable: Fix too many TestArchitectures tests getting disabled
Date: Tue, 27 Jan 2026 00:49:30 +0000
Message-ID: <484245.patch.f95c0e80aa79@nixpkgs.nixlore.dev>
In-Reply-To: <484245@nixpkgs.nixlore.dev>
References: <484245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484245/commits/f95c0e80aa79e2e352159662d2a44f6f3c1d7f16
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest only has prefix or infix matching. This sucks :(
---
 pkgs/by-name/cl/clickable/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickable/package.nix b/pkgs/by-name/cl/clickable/package.nix
index 012cbfc3fd31..aaa87abf5c83 100644
--- a/pkgs/by-name/cl/clickable/package.nix
+++ b/pkgs/by-name/cl/clickable/package.nix
@@ -50,9 +50,20 @@ python3Packages.buildPythonApplication rec {
     "TestReviewCommand and test_run and not test_run_with_path_arg"
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
-    # hardcode amd64
-    "TestArchitectures and test_arch and not test_arch_agnostic"
-    "TestArchitectures and test_restricted_arch and not test_restricted_arch_env"
+    # pytest's lack of exact nodeid matching or deselecting makes it impossible to nicely disable just
+    # test_architectures.py::TestArchitectures::test_arch (infix matching makes test_arch match test_architectures.py).
+    # Have to `or` for every other TestArchitectures test and then `not` that.
+    # What we want to disable: test_arch & test_restricted_arch
+    # Reason: they hardcode amd64
+    "TestArchitectures and not (${
+      lib.strings.concatStringsSep " or " [
+        "test_arch_agnostic"
+        "test_default_arch"
+        "test_fail_arch_agnostic"
+        "test_fail_in_restricted_arch"
+        "test_restricted_arch_env"
+      ]
+    })"
 
     # no -ide images on non-x86_64
     # https://gitlab.com/clickable/clickable/-/issues/478
