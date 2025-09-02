From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rlax: 0.1.7 -> 0.1.8
Date: Tue, 02 Sep 2025 09:07:27 +0000
Message-ID: <439472.patch.c2a0344b15a2@nixpkgs.nixlore.dev>
In-Reply-To: <439472@nixpkgs.nixlore.dev>
References: <439472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439472/commits/c2a0344b15a269b1f8192fa36b9414de2440a7a3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/rlax/compare/v0.1.7...v0.1.8

Changelog: https://github.com/google-deepmind/rlax/releases/tag/v0.1.8
---
 .../python-modules/rlax/default.nix           | 31 ++-----------------
 1 file changed, 2 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/rlax/default.nix b/pkgs/development/python-modules/rlax/default.nix
index b6a8a8c0a753..f4830da2ccd5 100644
--- a/pkgs/development/python-modules/rlax/default.nix
+++ b/pkgs/development/python-modules/rlax/default.nix
@@ -26,42 +26,16 @@
 
 buildPythonPackage rec {
   pname = "rlax";
-  version = "0.1.7";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "rlax";
     tag = "v${version}";
-    hash = "sha256-w5vhXBMUlcqlLTKA58QgQ4pxyGs3etxJLIFUVPhE7H8=";
+    hash = "sha256-E/zYFd5bfx58FfA3uR7hzRAIs844QzJA8TZTwmwDByk=";
   };
 
-  # TODO: remove these patches at the next release (already on master)
-  patches = [
-    (fetchpatch {
-      # Follow chex API change (https://github.com/google-deepmind/chex/pull/52)
-      name = "replace-deprecated-chex-assertions";
-      url = "https://github.com/google-deepmind/rlax/commit/30e7913a1102667137654d6e652a6c4b9e9ba1f4.patch";
-      hash = "sha256-OPnuTKEtwZ28hzR1660v3DcktxTYjhR1xYvFbQvOhgs=";
-    })
-    (fetchpatch {
-      name = "remove-deprecation-warning";
-      url = "https://github.com/google-deepmind/rlax/commit/dea6eb479ffc32156aefe73015387a762c6b4562.patch";
-      hash = "sha256-htDyDRJW0eQx7AmrS3Fl7Lbh2VAmoYiDgHSePsQUaWs=";
-    })
-    (fetchpatch {
-      name = "fix-deprecation-warnings";
-      url = "https://github.com/google-deepmind/rlax/commit/605e0ef8ad8f9a06e88d4aabbb7d50e086d0cf3a.patch";
-      hash = "sha256-GZ/nGMXne6Lv6yDm/29NVTWxLBVSzaPYKAfQOLHY4UI=";
-    })
-    # https://github.com/google-deepmind/rlax/pull/135
-    (fetchpatch {
-      name = "fix-jax-0.6.0-compat";
-      url = "https://github.com/google-deepmind/rlax/commit/461b4cf9b4239d6b1b83aad6e5946f68d8402b93.patch";
-      hash = "sha256-uPMpm4IcoBWJwnyuIRjQEfo0F9HIW/lrwecxGW/Yw38=";
-    })
-  ];
-
   build-system = [
     setuptools
   ];
@@ -74,7 +48,6 @@ buildPythonPackage rec {
     jax
     jaxlib
     numpy
-    tensorflow-probability
   ];
 
   nativeCheckInputs = [
