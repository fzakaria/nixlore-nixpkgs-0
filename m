From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imantics: build tagged version
Date: Wed, 18 Nov 2026 12:27:45 +0000
Message-ID: <589908.patch.82abce9c92fd@nixpkgs.nixlore.dev>
In-Reply-To: <589908@nixpkgs.nixlore.dev>
References: <589908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589908/commits/82abce9c92fd5b0d1ae2e953c635572ea766ddfc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imantics/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
index bd82c22c8d6a..31530b05d223 100644
--- a/pkgs/development/python-modules/imantics/default.nix
+++ b/pkgs/development/python-modules/imantics/default.nix
@@ -10,7 +10,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "imantics";
   version = "0.1.12";
   pyproject = true;
@@ -18,8 +18,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "jsbroks";
     repo = "imantics";
-    rev = "76d81036d8f92854d63ad9938dd76c718f8b482e";
-    hash = "sha256-qP5rhAXHD2KTt+Okboo6YzqIFwvBiOydgHCqxZB8Yv8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QsNpLkltXLsxYL0ddPyGJrE19b08uVwCsN37hzqy2WI=";
   };
 
   build-system = [ setuptools ];
@@ -41,4 +41,4 @@ buildPythonPackage {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.rakesh4g ];
   };
-}
+})
