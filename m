From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow-heif: fix build with libheif 1.23.7
Date: Sun, 01 Nov 2026 03:30:13 +0000
Message-ID: <581634.patch.36083be1c42e@nixpkgs.nixlore.dev>
In-Reply-To: <581634@nixpkgs.nixlore.dev>
References: <581634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581634/commits/36083be1c42ebdbd2117f68f4b65ccdde0d7e1bd
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pillow-heif/default.nix         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index 6e2a9b8935a3..7409f4123949 100644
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
