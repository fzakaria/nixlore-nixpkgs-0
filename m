From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.triton: 3.7.1 -> 3.8.0
Date: Thu, 03 Sep 2026 13:08:06 +0000
Message-ID: <559522.patch.d43a0d98878e@nixpkgs.nixlore.dev>
In-Reply-To: <559522@nixpkgs.nixlore.dev>
References: <559522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559522/commits/d43a0d98878e91be4f94e64e390558f5aa95c9e1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/triton-lang/triton/compare/v3.7.1...v3.8.0

Changelog: https://github.com/triton-lang/triton/releases/tag/v3.8.0
---
 .../python-modules/triton/default.nix         | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index b82dcbe3e6f4..19c49af66d9c 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -25,6 +25,7 @@
   gtest,
   libxml2,
   ncurses,
+  nlohmann_json,
   pybind11,
   zlib,
 
@@ -47,7 +48,7 @@ let
 in
 buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "triton";
-  version = "3.7.1";
+  version = "3.8.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -56,7 +57,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     owner = "triton-lang";
     repo = "triton";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2+NAHZZjFQxj+9UGiNpk4TVAKW6nydw1L1FTTJpNya4=";
+    hash = "sha256-ynBRAtCxAkEmV470rxZ7h6I1MBMEDd5OImH4ZhBAj3Y=";
   };
 
   patches = [
@@ -90,10 +91,18 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     # Avoid downloading dependencies remove any downloads
     + ''
       substituteInPlace setup.py \
-        --replace-fail "[get_json_package_info()]" "[]" \
-        --replace-fail "[get_llvm_package_info()]" "[]" \
-        --replace-fail 'yield ("triton.profiler", "third_party/proton/proton")' 'pass' \
-        --replace-fail "curr_version.group(1) != version" "False"
+        --replace-fail 'yield ("triton.profiler", "third_party/proton/proton")' 'pass'
+    ''
+    # `is_git_repo` shells out to `git`, which is absent from the sandbox, and only
+    # handles `CalledProcessError`. Upstream already tolerates a missing `git` at the
+    # call site: https://github.com/triton-lang/triton/blob/v3.8.0/setup.py#L84
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          'except subprocess.CalledProcessError:
+              return False' \
+          'except (subprocess.CalledProcessError, FileNotFoundError):
+              return False'
     ''
     # Don't fetch googletest
     + ''
@@ -138,6 +147,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "LLVM_SYSPATH" "${llvm}")
+    (lib.cmakeFeature "JSON_SYSPATH" "${nlohmann_json}")
 
     # `find_package` is called with `NO_DEFAULT_PATH`
     # https://cmake.org/cmake/help/latest/command/find_package.html
