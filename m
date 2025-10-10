From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyspeex-noise: 1.0.2 -> 2.0.0
Date: Fri, 10 Oct 2025 04:15:02 +0000
Message-ID: <450546.patch.5da11e8e5691@nixpkgs.nixlore.dev>
In-Reply-To: <450546@nixpkgs.nixlore.dev>
References: <450546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450546/commits/5da11e8e5691bdb0f71f18821b63aac3f7377847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rhasspy/pyspeex-noise/compare/1.0.2...v2.0.0

Changelog: https://github.com/rhasspy/pyspeex-noise/blob/v2.0.0/CHANGELOG.md
---
 .../python-modules/pyspeex-noise/default.nix           | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyspeex-noise/default.nix b/pkgs/development/python-modules/pyspeex-noise/default.nix
index 493ba3b44375..58d3de1d71c6 100644
--- a/pkgs/development/python-modules/pyspeex-noise/default.nix
+++ b/pkgs/development/python-modules/pyspeex-noise/default.nix
@@ -2,25 +2,23 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  pybind11,
   pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyspeex-noise";
-  version = "1.0.2";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "pyspeex-noise";
-    tag = version;
-    hash = "sha256-XtLA5yVVCZdpALPu3fx+U+aaA729Vs1UeOJsIm6/S+k=";
+    tag = "v${version}";
+    hash = "sha256-sOm3zYXI84c/8Qh4rvEZGcBo/avqS+ul+uLwtmCCc1I=";
   };
 
   build-system = [
-    pybind11
     setuptools
   ];
 
@@ -31,7 +29,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/rhasspy/pyspeex-noise/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/rhasspy/pyspeex-noise/blob/${src.tag}/CHANGELOG.md";
     description = "Noise suppression and automatic gain with speex";
     homepage = "https://github.com/rhasspy/pyspeex-noise";
     license = with lib.licenses; [
