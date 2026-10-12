From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pymupdf: patch to fix CVE-2026-82035
Date: Mon, 12 Oct 2026 19:31:22 +0000
Message-ID: <573327.patch.116fbe57837b@nixpkgs.nixlore.dev>
In-Reply-To: <573327@nixpkgs.nixlore.dev>
References: <573327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573327/commits/116fbe57837b469f2e3e68203d2cc668b5de30fa
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymupdf/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index c214634cfa06..d4deed43c2f8 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   python,
   toPythonModule,
 
@@ -62,6 +63,12 @@ buildPythonPackage (finalAttrs: {
   patches = [
     # `conftest.py` tries to run `pip install` to install test dependencies.
     ./conftest-dont-pip-install.patch
+    # CVE-2026-82035
+    (fetchpatch {
+      name = "extract_objects(): avoid path escape from directory";
+      url = "https://github.com/pymupdf/PyMuPDF/commit/b2c8f3a859fed35c379a44df566f770dc3e18605.patch";
+      hash = "sha256-YW1UtGhDJh69YKPCtZS7MqsisbltEKZeGMFU3RUQVHw=";
+    })
   ];
 
   # swig is not wrapped as Python package
