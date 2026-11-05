From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybloomfilter3: fix version metadata
Date: Thu, 05 Nov 2026 14:18:40 +0000
Message-ID: <583630.patch.7fa25653e06e@nixpkgs.nixlore.dev>
In-Reply-To: <583630@nixpkgs.nixlore.dev>
References: <583630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583630/commits/7fa25653e06e7c25ccd7d404e92a9cc804b97526
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/development/python-modules/pybloomfilter3/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pybloomfilter3/default.nix b/pkgs/development/python-modules/pybloomfilter3/default.nix
index 59d4a513df0b..7404f51baff4 100644
--- a/pkgs/development/python-modules/pybloomfilter3/default.nix
+++ b/pkgs/development/python-modules/pybloomfilter3/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pyprojectVersionPatchHook,
   # build
   setuptools,
   cython,
@@ -21,6 +22,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-vUaU0U5Smmm+k+i54uKu/R2qpoCbdq3LrjU4/BBEMq8=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [
     setuptools
     cython
