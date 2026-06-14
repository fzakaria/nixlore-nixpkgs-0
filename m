From: "mikaeladev" <mikaeladev@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvibrant: 1.2.0-unstable-595.58.03 -> 1.2.1-unstable-610.43.02
Date: Sun, 14 Jun 2026 07:12:51 +0000
Message-ID: <531579.patch.36eaf968cffd@nixpkgs.nixlore.dev>
In-Reply-To: <531579@nixpkgs.nixlore.dev>
References: <531579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531579/commits/36eaf968cffdcb99bda8241f32470a55f3b0c75b
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce3af6b00b62c506cb7b212b6404cf0246c42c46)
---
 pkgs/by-name/nv/nvibrant/hatch_build.patch | 60 ++++++++++++----------
 pkgs/by-name/nv/nvibrant/package.nix       |  8 +--
 2 files changed, 38 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/nv/nvibrant/hatch_build.patch b/pkgs/by-name/nv/nvibrant/hatch_build.patch
index efd8f524aaad..ccbc86f72e58 100644
--- a/pkgs/by-name/nv/nvibrant/hatch_build.patch
+++ b/pkgs/by-name/nv/nvibrant/hatch_build.patch
@@ -1,16 +1,25 @@
 diff --git a/hatch_build.py b/hatch_build.py
-index 036079a..fa2275e 100644
+index da19ad8..f33e582 100644
 --- a/hatch_build.py
 +++ b/hatch_build.py
-@@ -1,6 +1,5 @@
+@@ -1,7 +1,6 @@
+ import hashlib
  import os
  import subprocess
 -import sys
  from pathlib import Path
  from tempfile import TemporaryDirectory
  
-@@ -58,28 +57,27 @@ class BuildHook(BuildHookInterface):
+@@ -57,46 +56,33 @@ class BuildHook(BuildHookInterface):
  
+         build_data["pure_python"] = False
+ 
+-        # Ensure submodule on git main
+-        subprocess.check_call(
+-            ("git", "submodule", "update", "--init", "--remote"),
+-            cwd=Dirs.repository,
+-        )
+-
          # Configure the project
          subprocess.check_call((
 -            sys.executable, "-m", "mesonbuild.mesonmain",
@@ -20,11 +29,23 @@ index 036079a..fa2275e 100644
              "--reconfigure", "--wipe",
          ), cwd=Dirs.repository)
  
+-        # Intended operation
+-        subprocess.check_call(
+-            ("git", "config", "advice.detachedHead", "false"),
+-            cwd=Dirs.opengpu,
+-        )
+-
+         # Keep track of breaking changes
+         hashes: dict[str, str] = dict()
+ 
          # Make binaries for all known driver version
-         for driver in subprocess.check_output(
--            ("git", "tag"), cwd=Dirs.opengpu
-+            ("cat", "./SOURCE_TAGS"), cwd=Dirs.opengpu
-         ).decode().strip().splitlines():
+-        for driver in sorted(subprocess.check_output(
+-            args=("git", "tag"),
++        for driver in subprocess.check_output(
++            args=("cat", "./SOURCE_TAGS"),
+             cwd=Dirs.opengpu
+-        ).decode().strip().splitlines()):
++        ).decode().strip().splitlines():
  
              # Checkout driver version
 -            subprocess.check_call(
@@ -48,29 +69,16 @@ index 036079a..fa2275e 100644
  
              # Find and vendor the binary for this version
              binary = Dirs.build.joinpath("nvibrant")
-@@ -90,25 +88,3 @@ class BuildHook(BuildHookInterface):
+@@ -109,12 +95,6 @@ class BuildHook(BuildHookInterface):
+             build_data["force_include"][str(target)] = f"nvibrant/resources/{target.name}"
+             hashes.setdefault(hashlib.md5(target.read_bytes()).hexdigest(), driver)
  
-             # Include in the wheel
-             build["force_include"][str(target)] = f"nvibrant/resources/{target.name}"
--
 -        # Revert back main branch
 -        subprocess.check_call(
 -            ("git", "checkout", "-f", "main"),
 -            cwd=Dirs.opengpu
 -        )
 -
--# --------------------------------------------------------------------------- #
--
--if __name__ == '__main__':
--
--    # Intended operation
--    subprocess.check_call(
--        ("git", "config", "advice.detachedHead", "false"),
--        cwd=Dirs.opengpu,
--    )
--
--    environ = os.environ.copy()
--    subprocess.check_call(
--        args=("uv", "build", "--wheel", "-o", Dirs.dist),
--        cwd=Dirs.repository,
--    )
+         print("\nBreaking changes across driver versions:")
+ 
+         for hashsum, driver in hashes.items():
diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
index dc0da3ee3f02..d2ebbb444698 100644
--- a/pkgs/by-name/nv/nvibrant/package.nix
+++ b/pkgs/by-name/nv/nvibrant/package.nix
@@ -14,10 +14,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   passthru = {
-    nvibrantVersion = "1.2.0";
+    nvibrantVersion = "1.2.1";
 
     oldestDriverVersion = "515.43.04";
-    latestDriverVersion = "595.58.03";
+    latestDriverVersion = "610.43.02";
 
     _version = lib.concatStringsSep "-" [
       finalAttrs.passthru.nvibrantVersion
@@ -31,14 +31,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
         repo = "nvibrant";
         name = "nvibrant";
         tag = "v${finalAttrs.passthru.nvibrantVersion}";
-        hash = "sha256-OQo+VGWz8LNpsCdXbJXWWCrnVE0+t4s220uJ+pTHVKs=";
+        hash = "sha256-M83WSQiJwzFZl8ECkZjKigvLTlMkzRa6o2hqPOt1378=";
       };
       open-gpu = fetchFromGitHub {
         owner = "nvidia";
         repo = "open-gpu-kernel-modules";
         name = "open-gpu";
         tag = finalAttrs.passthru.oldestDriverVersion;
-        hash = "sha256-pSVK5oVob4QBo18ULHnQfO3UrTcC5lDDrTR9ec9pDp8=";
+        hash = "sha256-MfLR5sYSjBrENWkCChcS9rk1zSlRFfTRpof/4lQ3qow=";
 
         # since .git isn't deterministic, we can't use it to checkout tags in
         # the build phase, so instead we generate patches for each version
