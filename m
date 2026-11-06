From: "lillecarl" <carl.andersson@dynamist.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nanobind: fix build on free-threaded Python
Date: Fri, 06 Nov 2026 12:08:49 +0000
Message-ID: <583989.patch.468819b81c81@nixpkgs.nixlore.dev>
In-Reply-To: <583989@nixpkgs.nixlore.dev>
References: <583989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583989/commits/468819b81c815125002125035f8ad540d576b362
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmake hook configures nanobind as the top-level project, so
find_package(Python) runs. CMake's FindPython defaults the gil_disabled
field of Python_FIND_ABI to OFF and refuses a free-threaded interpreter
with "Wrong ABI". Allow it when python.isFreeThreaded is true. The
flag is absent otherwise, so GIL builds do not change.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/nanobind/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index d584c34bd957..0c14a0d15033 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  isFreeThreaded,
 
   # build-system
   cmake,
@@ -48,6 +49,13 @@ buildPythonPackage (finalAttrs: {
 
   dontUseCmakeBuildDir = true;
 
+  # The cmake hook configures nanobind as the top-level project, which runs
+  # find_package(Python). FindPython refuses a free-threaded interpreter
+  # unless the fourth field (gil_disabled) of Python_FIND_ABI allows it.
+  cmakeFlags = lib.optionals isFreeThreaded [
+    (lib.cmakeFeature "Python_FIND_ABI" "ANY;ANY;ANY;ON")
+  ];
+
   # nanobind check requires heavy dependencies such as tensorflow
   # which are less than ideal to be imported in children packages that
   # use it as build-system parameter.
