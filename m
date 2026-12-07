From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lief: don't build Python bindings when cross-compiling
Date: Mon, 07 Dec 2026 10:13:59 +0000
Message-ID: <598691.patch.bf6fbbfa8b8f@nixpkgs.nixlore.dev>
In-Reply-To: <598691@nixpkgs.nixlore.dev>
References: <598691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598691/commits/bf6fbbfa8b8f5c304f1830b3b9047de4b733c965
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python bindings are built with nanobind, which requires running the
target Python interpreter to locate its development artifacts. CMake's
FindPython refuses to do that when CMAKE_CROSSCOMPILING is set, so
configuring fails with:

  Could NOT find Python (missing: Python_INCLUDE_DIRS Development.Module)

This affects every cross target, not just riscv64. Node.js only consumes
lief as a C/C++ library via pkg-config, so default the bindings off when
cross-compiling and have python3Packages.lief request them explicitly.

Assisted-by: OpenCode (MiniMax M4)
---
 pkgs/by-name/li/lief/package.nix   | 4 +++-
 pkgs/top-level/python-packages.nix | 8 +++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lief/package.nix b/pkgs/by-name/li/lief/package.nix
index 82ea25a01c56..0faa02b51318 100644
--- a/pkgs/by-name/li/lief/package.nix
+++ b/pkgs/by-name/li/lief/package.nix
@@ -8,7 +8,9 @@
   nix-update-script,
   testers,
   validatePkgConfig,
-  withPython ? true,
+  # nanobind needs to run the target Python interpreter, which CMake's
+  # FindPython refuses to do when cross-compiling. Request explicitly if needed.
+  withPython ? stdenv.hostPlatform == stdenv.buildPlatform,
   withRust ? true,
 }:
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c759c0f95b1..675fa0d7690b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10104,7 +10104,13 @@ self: super: with self; {
 
   lida = callPackage ../development/python-modules/lida { };
 
-  lief = (toPythonModule (pkgs.lief.override { python3 = python; })).py;
+  lief =
+    (toPythonModule (
+      pkgs.lief.override {
+        python3 = python;
+        withPython = true;
+      }
+    )).py;
 
   life360 = callPackage ../development/python-modules/life360 { };
 
