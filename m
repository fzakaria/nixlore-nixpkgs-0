From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libapparmor: fix cross compilation
Date: Sun, 04 Jan 2026 10:03:00 +0000
Message-ID: <476808.patch.f3fcd71c7abd@nixpkgs.nixlore.dev>
In-Reply-To: <476808@nixpkgs.nixlore.dev>
References: <476808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476808/commits/f3fcd71c7abdf5c993e73632fc2326473c271470
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the previous code was supplying unspliced `python` (as a buildInput)
and `setuptools` (as a nativeBuildInput) all from the same package set.
in the case of
`pkgsCross.aarch64-multiplatform.python3Packages.libapparmor`, that
results in an aarch64 `setuptools` hook attempting to be run on the
(x86_64) build machine.

by going through `callPackage`, we can supply `pkgs.libapparmor` with
spliced versions of these inputs that are suitable for either
buildInputs/nativeBuildInputs/etc.
---
 pkgs/top-level/python-packages.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9f0fc43bfae..92b31b853389 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8433,11 +8433,18 @@ self: super: with self; {
 
   libais = callPackage ../development/python-modules/libais { };
 
-  libapparmor = toPythonModule (
-    pkgs.libapparmor.override {
-      python3Packages = self;
-    }
-  );
+  libapparmor = callPackage (
+    {
+      python,
+      pythonImportsCheckHook,
+      setuptools,
+    }@python3Packages:
+    toPythonModule (
+      pkgs.libapparmor.override {
+        inherit python3Packages;
+      }
+    )
+  ) { };
 
   libarchive-c = callPackage ../development/python-modules/libarchive-c {
     inherit (pkgs) libarchive;
