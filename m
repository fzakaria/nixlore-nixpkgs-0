From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow-heif: fix build with libheif 1.23.7
Date: Sun, 01 Nov 2026 05:39:36 +0000
Message-ID: <581655.patch.4dcb301046da@nixpkgs.nixlore.dev>
In-Reply-To: <581655@nixpkgs.nixlore.dev>
References: <581655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581655/commits/4dcb301046daa0b79018d0f75c257631b7b34d80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 36083be1c42ebdbd2117f68f4b65ccdde0d7e1bd)
---
 .../python-modules/pillow-heif/default.nix         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index d794dfcd11c5..84813360c1a4 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   cmake,
@@ -37,6 +38,19 @@ buildPythonPackage rec {
     hash = "sha256-jDQDcKsHKCG3RJ1AlMx+XB0R1/MhT+avI7/aBo8+sFo=";
   };
 
+  patches = [
+    # fix compatibility with libheif 1.23.7
+    (fetchpatch {
+      url = "https://github.com/bigcat88/pillow_heif/commit/558ee2bfbe85a64b4371bcc1bc067883c5f9573d.diff";
+      excludes = [
+        "CHANGELOG.md"
+        "LICENSES_bundled.txt"
+        "libheif/*"
+      ];
+      hash = "sha256-ToIAnz4PH87gyIBTnB57n3hA9BZXxtw0tS9mW4LUAGA=";
+    })
+  ];
+
   postPatch = ''
     sed -i '/addopts/d' pyproject.toml
     substituteInPlace setup.py \
