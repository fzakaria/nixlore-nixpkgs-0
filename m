From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tokenspeed-triton: patch CMakeLists to fix build failure
Date: Thu, 06 Aug 2026 06:36:23 +0000
Message-ID: <549770.patch.9e6df3560c44@nixpkgs.nixlore.dev>
In-Reply-To: <549770@nixpkgs.nixlore.dev>
References: <549770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549770/commits/9e6df3560c44e76a3b4de4712688c8906eae183d
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nanobind >= 2.13 also requires the `Python::Interpreter` target, which
upstream's `find_package(Python3)` -> `find_package(Python)` bridge
misses:

https://github.com/wjakob/nanobind/commit/706131bef6771ad3634b1d772f029f65b7ea8bd2
---
 .../python-modules/tokenspeed-triton/default.nix   | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/tokenspeed-triton/default.nix b/pkgs/development/python-modules/tokenspeed-triton/default.nix
index f63b1973cee8..25c767a3bea0 100644
--- a/pkgs/development/python-modules/tokenspeed-triton/default.nix
+++ b/pkgs/development/python-modules/tokenspeed-triton/default.nix
@@ -40,6 +40,20 @@ buildPythonPackage (finalAttrs: {
     substituteInPlace pyproject.toml \
       --replace-fail "cmake>=3.20,<4.0" "cmake>=3.20" \
       --replace-fail "nanobind==2.10.2" "nanobind>=2.10.2"
+  ''
+
+  # nanobind >= 2.13 also requires the `Python::Interpreter`
+  # target, which upstream's `find_package(Python3)` ->
+  # `find_package(Python)` bridge misses:
+  # https://github.com/wjakob/nanobind/commit/706131bef6771ad3634b1d772f029f65b7ea8bd2
+  + ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'if(NOT TARGET Python::Module)' \
+        'if(NOT TARGET Python::Interpreter)
+      add_executable(Python::Interpreter ALIAS Python3::Interpreter)
+    endif()
+    if(NOT TARGET Python::Module)'
   '';
 
   build-system = [
