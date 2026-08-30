From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] or-tools: fix for python 3.14
Date: Sun, 30 Aug 2026 22:30:13 +0000
Message-ID: <558183.patch.832e11c08e1b@nixpkgs.nixlore.dev>
In-Reply-To: <558183@nixpkgs.nixlore.dev>
References: <558183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558183/commits/832e11c08e1b2aa87c2f70d959339018b0f146d2
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/or-tools/package.nix         | 10 +++++-----
 pkgs/by-name/or/or-tools/pybind11-2.13.6.nix |  2 ++
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index eb312fbff8cc..7a686664caf7 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -100,6 +100,11 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-BNB3KlgjpWcZtb9e68Jkc/4xC4K0c+Iisw0eS6ltYXE=";
     })
     ./0001-Fix-up-broken-CMake-rules-for-bundled-pybind-stuff.patch
+    (fetchpatch {
+      name = "0001-contrib-remove-deprecated-check_dependencies.py.patch";
+      url = "https://github.com/google/or-tools/commit/957379e02204e04acb3da71b5431ea092e8e8a29.diff?full_index=1";
+      hash = "sha256-DPbe1br1EHJ/4F3p53Lr6rUNwAatN64x/Jsl5WZS3kk=";
+    })
   ];
 
   # or-tools normally attempts to build Protobuf for the build platform when
@@ -243,10 +248,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "fzn-cp-sat";
     maintainers = with lib.maintainers; [ andersk ];
     platforms = with lib.platforms; linux ++ darwin;
-
-    # Only version 9.15 adds support for Python 3.14: https://github.com/google/or-tools/releases/tag/v9.15
-    # Also this package is tied to pybind 2.13.6, and only 3.0.0 supports Python 3.14: https://github.com/pybind/pybind11/releases/tag/v3.0.0
-    # Also, nix review fails to build python314Packages.ortools
-    broken = python3.pythonAtLeast "3.14";
   };
 })
diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
index 3d0ac47cc7ac..f6db73a50985 100644
--- a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
+++ b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
@@ -96,6 +96,8 @@ buildPythonPackage (finalAttrs: {
     "tests/extra_python_package/test_files.py"
     # tests that try to parse setuptools stdout
     "tests/extra_setuptools/test_setuphelper.py"
+    # pytest change
+    "tests/test_operator_overloading.py"
   ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
