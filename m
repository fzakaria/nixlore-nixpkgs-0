From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ranger: switch to pyproject format
Date: Sat, 29 Nov 2025 11:31:02 +0000
Message-ID: <466236.patch.e457d4aba141@nixpkgs.nixlore.dev>
In-Reply-To: <466236@nixpkgs.nixlore.dev>
References: <466236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466236/commits/e457d4aba14142c87b5ec505376b9aa765bcd04e
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 05f1efb584d6..c78eed9d0e3c 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -20,7 +20,7 @@
 python3Packages.buildPythonApplication {
   pname = "ranger";
   version = "1.9.3-unstable-2025-11-14";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranger";
@@ -29,18 +29,23 @@ python3Packages.buildPythonApplication {
     hash = "sha256-vn1rAOFB2vq04Y/WAE44iH/b/zamAmvq8putUKwNqR8=";
   };
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-    astroid
-    pylint
+  build-system = with python3Packages; [
+    setuptools
   ];
-  propagatedBuildInputs =
+
+  dependencies =
     [ ]
     ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ]
     ++ lib.optionals neoVimSupport [ python3Packages.pynvim ]
     ++ lib.optionals improvedEncodingDetection [ python3Packages.chardet ]
     ++ lib.optionals rightToLeftTextSupport [ python3Packages.python-bidi ];
 
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    astroid
+    pylint
+  ];
+
   makeWrapperArgs = [
     "--prefix"
     "PATH"
