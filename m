From: "mikaeladev" <mikaeladev@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvibrant: 1.2.1-unstable-610.43.02 -> 1.3.1-unstable-620.73.04
Date: Wed, 25 Nov 2026 12:07:46 +0000
Message-ID: <593023.patch.939145b3f4d2@nixpkgs.nixlore.dev>
In-Reply-To: <593023@nixpkgs.nixlore.dev>
References: <593023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593023/commits/939145b3f4d21fc5ffe31892c5f24c6b7d35c3fd
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvibrant/hatch_build.patch | 12 ++++++------
 pkgs/by-name/nv/nvibrant/package.nix       | 10 +++++-----
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/nv/nvibrant/hatch_build.patch b/pkgs/by-name/nv/nvibrant/hatch_build.patch
index ccbc86f72e58..5678ce3f4950 100644
--- a/pkgs/by-name/nv/nvibrant/hatch_build.patch
+++ b/pkgs/by-name/nv/nvibrant/hatch_build.patch
@@ -1,16 +1,16 @@
 diff --git a/hatch_build.py b/hatch_build.py
-index da19ad8..f33e582 100644
+index 1f2cf93..048a7a6 100644
 --- a/hatch_build.py
 +++ b/hatch_build.py
-@@ -1,7 +1,6 @@
+@@ -1,6 +1,6 @@
  import hashlib
- import os
++import os
  import subprocess
 -import sys
  from pathlib import Path
  from tempfile import TemporaryDirectory
  
-@@ -57,46 +56,33 @@ class BuildHook(BuildHookInterface):
+@@ -56,46 +56,33 @@ class BuildHook(BuildHookInterface):
  
          build_data["pure_python"] = False
  
@@ -36,7 +36,7 @@ index da19ad8..f33e582 100644
 -        )
 -
          # Keep track of breaking changes
-         hashes: dict[str, str] = dict()
+         hashes: dict[str, str] = {}
  
          # Make binaries for all known driver version
 -        for driver in sorted(subprocess.check_output(
@@ -69,7 +69,7 @@ index da19ad8..f33e582 100644
  
              # Find and vendor the binary for this version
              binary = Dirs.build.joinpath("nvibrant")
-@@ -109,12 +95,6 @@ class BuildHook(BuildHookInterface):
+@@ -108,12 +95,6 @@ class BuildHook(BuildHookInterface):
              build_data["force_include"][str(target)] = f"nvibrant/resources/{target.name}"
              hashes.setdefault(hashlib.md5(target.read_bytes()).hexdigest(), driver)
  
diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
index d2ebbb444698..f7b3c00abcf1 100644
--- a/pkgs/by-name/nv/nvibrant/package.nix
+++ b/pkgs/by-name/nv/nvibrant/package.nix
@@ -14,10 +14,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   passthru = {
-    nvibrantVersion = "1.2.1";
+    nvibrantVersion = "1.3.1";
 
     oldestDriverVersion = "515.43.04";
-    latestDriverVersion = "610.43.02";
+    latestDriverVersion = "620.73.04";
 
     _version = lib.concatStringsSep "-" [
       finalAttrs.passthru.nvibrantVersion
@@ -31,14 +31,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
         repo = "nvibrant";
         name = "nvibrant";
         tag = "v${finalAttrs.passthru.nvibrantVersion}";
-        hash = "sha256-M83WSQiJwzFZl8ECkZjKigvLTlMkzRa6o2hqPOt1378=";
+        hash = "sha256-7jNFzgdP740TNfQ+8zI3qhIAdlrCNh/zPSk9iACmxJY=";
       };
       open-gpu = fetchFromGitHub {
         owner = "nvidia";
         repo = "open-gpu-kernel-modules";
         name = "open-gpu";
         tag = finalAttrs.passthru.oldestDriverVersion;
-        hash = "sha256-MfLR5sYSjBrENWkCChcS9rk1zSlRFfTRpof/4lQ3qow=";
+        hash = "sha256-ftIBcSQGYfXAVXUPjqMcDiElofLKL7Idr9KoR/93JzU=";
 
         # since .git isn't deterministic, we can't use it to checkout tags in
         # the build phase, so instead we generate patches for each version
@@ -140,7 +140,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   meta = {
-    description = "Configure NVIDIA's Digital Vibrance on Wayland";
+    description = "NVIDIA Digital Vibrance and Dithering on Wayland";
     homepage = "https://github.com/Tremeschin/nvibrant";
     mainProgram = "nvibrant";
     license = lib.licenses.gpl3Only;
