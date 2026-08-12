From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] or-tools: fix Python 3.14 support, drop broken marker
Date: Wed, 12 Aug 2026 14:13:34 +0000
Message-ID: <551898.patch.83cb3b3209cb@nixpkgs.nixlore.dev>
In-Reply-To: <551898@nixpkgs.nixlore.dev>
References: <551898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551898/commits/83cb3b3209cbee261e10bea91afd913c981ec2e4
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two independent, pre-existing issues blocked building or-tools under
Python 3.14 (nixpkgs' current default):

- The vendored pybind11 2.13.6 failed its own test suite
  (test_return_set_of_unhashable): Python 3.14 reworded TypeError's
  unhashable-type message so it no longer starts with "unhashable
  type:" (now embedded mid-message). pybind11's actual behavior is
  unchanged; backport the fix from upstream pybind/pybind11#5646,
  along with that PR's _Py_fopen_obj -> Py_fopen rename (3.14 removed
  the old symbol), fetched directly from the two upstream commits that
  introduce each change.

- examples/contrib/check_dependencies.py imports
  `from pkg_resources import parse_version`, which current setuptools
  no longer provides. The import is unused dead code (parse_version is
  never called), so just drop it.

Verified: pybind11's own test suite passes clean (1559 assertions, 17
test cases; 885 passed, 15 skipped), or-tools' full ctest suite passes
(611/611), and `nix build .#or-tools` succeeds with no allow-broken
workarounds needed.

Assisted-by: Claude Code (Claude Sonnet 5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/or/or-tools/package.nix         | 10 +++++-----
 pkgs/by-name/or/or-tools/pybind11-2.13.6.nix | 20 ++++++++++++++++++--
 2 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index eb312fbff8cc..d6be87748ada 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -109,6 +109,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt \
       --replace-fail 'set(BUILD_protobuf_matchers ON)' 'set(BUILD_protobuf_matchers OFF)'
   ''
+  # pkg_resources was dropped from setuptools and is unused in this file
+  + ''
+    substituteInPlace examples/contrib/check_dependencies.py \
+      --replace-fail 'from pkg_resources import parse_version' ""
+  ''
   # Patches from OpenSUSE:
   # https://build.opensuse.org/projects/science/packages/google-or-tools/files/google-or-tools.spec?expand=1
   + ''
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
index 3d0ac47cc7ac..e54359c34b95 100644
--- a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
+++ b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
@@ -6,6 +6,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   setuptools,
@@ -41,8 +42,23 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
   };
 
-  # https://github.com/google/or-tools/commit/7f29b27840436e19b6530d5c7f23eeadd819bd3e
-  patches = [ ./pybind11.patch ];
+  patches = [
+    # From pybind/pybind11#5305, merged upstream.
+    # TODO: remove when updating to a newer pybind11 release.
+    ./pybind11.patch
+    # Python 3.14 support, from pybind/pybind11#5646.
+    (fetchpatch {
+      name = "pybind11-python314-fopen.patch";
+      url = "https://github.com/pybind/pybind11/commit/3bd75bddf966ca32fec6e7d7ffc25630431e8815.patch";
+      includes = [ "include/pybind11/eval.h" ];
+      hash = "sha256-98gdGDUQFM/0el6j+fqyBppOfrjub4Cyxlu7wc7S8SQ=";
+    })
+    (fetchpatch {
+      name = "pybind11-python314-unhashable-message.patch";
+      url = "https://github.com/pybind/pybind11/commit/236b32f5c53665c1b1ea3d70f4a776287dadf863.patch";
+      hash = "sha256-zCapiTpNuPyYepOYmHCRjEFOn8z0UmlT2PmgX59XzM8=";
+    })
+  ];
 
   build-system = [
     cmake
