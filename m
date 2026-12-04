From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flatlatex: fix build/test on python 3.14
Date: Fri, 04 Dec 2026 22:45:41 +0000
Message-ID: <597708.patch.16be2f34dbb4@nixpkgs.nixlore.dev>
In-Reply-To: <597708@nixpkgs.nixlore.dev>
References: <597708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597708/commits/16be2f34dbb4c1f45dc919d506709656e3a849e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test was failing and preventing this package from building on python
3.14, as it used the `ast.Constant.s` alias removed in that version.
This applies the one-line fix from upstream PR jb-leger/flatlatex#5
(also used by Debian) with substituteInPlace, since the PR is unmerged.
`.value` is available since python 3.8, so no version guard is needed.

(cherry picked from commit 831ce8fefbbb32a2e049e8ff5d54934cc5dc7185)
---
 pkgs/development/python-modules/flatlatex/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flatlatex/default.nix b/pkgs/development/python-modules/flatlatex/default.nix
index 3cf6702109fc..6b070e17f6a9 100644
--- a/pkgs/development/python-modules/flatlatex/default.nix
+++ b/pkgs/development/python-modules/flatlatex/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonAtLeast,
   setuptools,
   pytestCheckHook,
   regex,
@@ -18,7 +17,11 @@ buildPythonPackage rec {
     hash = "sha256-UXDhvNT8y1K9vf8wCxS2hzBIO8RvaiqJ964rsCTk0Tk=";
   };
 
-  disabled = pythonAtLeast "3.14";
+  # Python 3.14 support: https://github.com/jb-leger/flatlatex/pull/5
+  postPatch = ''
+    substituteInPlace flatlatex/tests/test_data_consistancy.py \
+      --replace-fail "return x.s" "return x.value"
+  '';
 
   build-system = [
     setuptools
