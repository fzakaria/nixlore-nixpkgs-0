From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: 0.68.1 -> 0.71.0
Date: Sun, 16 Nov 2025 23:43:33 +0000
Message-ID: <462415.patch.a97fd416324b@nixpkgs.nixlore.dev>
In-Reply-To: <462415@nixpkgs.nixlore.dev>
References: <462415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462415/commits/a97fd416324b7c3562d84ecbeecaefd812cae46f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fromager/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 66601939fd7a..667c1dbfe276 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
@@ -7,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fromager";
-  version = "0.68.1";
+  version = "0.71.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "fromager";
     tag = version;
-    hash = "sha256-7NM8hRsMnnHWxzjwNv/cLIm9iOUsUEzoCwPuFUN8+hk=";
+    hash = "sha256-3zz37BZx8FcKNl8mSmClIrZxvL+2AS0hJDct6K7BhBE=";
   };
 
   build-system = with python3.pkgs; [
@@ -65,6 +66,11 @@ python3.pkgs.buildPythonApplication rec {
     # Accessing pypi.org (not allowed in sandbox)
     "test_get_build_backend_dependencies"
     "test_get_build_sdist_dependencies"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
+    # Assumes platform.machine() returns 'arm64' on ARM64, which is not true for Linux.
+    # Re-enable once https://github.com/python-wheel-build/fromager/pull/849 is merged.
+    "test_add_constraint_conflict"
   ];
 
   meta = {
