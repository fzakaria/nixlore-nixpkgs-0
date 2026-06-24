From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Revert "python3Packages.pycapnp: backport patch for py314 compat"
Date: Wed, 24 Jun 2026 11:25:16 +0000
Message-ID: <534906.patch.ce113a1be552@nixpkgs.nixlore.dev>
In-Reply-To: <534906@nixpkgs.nixlore.dev>
References: <534906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534906/commits/ce113a1be55206fbb91c1969cb82f615d4dfc7ff
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9518afa893a183c0154b8597d6f5cd587dc1b5a1.

Patch already included in 2.2.3 which causes applying the patch to fail
---
 pkgs/development/python-modules/pycapnp/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/pycapnp/default.nix b/pkgs/development/python-modules/pycapnp/default.nix
index c5c58935f5d4..d60a1b28d4b3 100644
--- a/pkgs/development/python-modules/pycapnp/default.nix
+++ b/pkgs/development/python-modules/pycapnp/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   replaceVars,
   fetchFromGitHub,
-  fetchpatch,
   setuptools,
   wheel,
   capnproto,
@@ -36,12 +35,6 @@ buildPythonPackage rec {
     # other than the builtin schemas (based on quick GitHub code search), so I don't
     # think it's worthwhile.
     (replaceVars ./include-paths.patch { inherit capnproto; })
-
-    (fetchpatch {
-      url = "https://github.com/capnproto/pycapnp/commit/aa90ab6844df4718f02e2ca4974858d5ab0b079c.patch";
-      name = "python314-compat.patch";
-      hash = "sha256-pscOdgPotLZsW0XWyRTJigIDl3uWOizA1W0gQGZHSyg=";
-    })
   ];
 
   build-system = [
