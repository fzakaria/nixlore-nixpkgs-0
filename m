From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tabview: modernize
Date: Thu, 06 Aug 2026 21:47:44 +0000
Message-ID: <550004.patch.2cbf09c4323f@nixpkgs.nixlore.dev>
In-Reply-To: <550004@nixpkgs.nixlore.dev>
References: <550004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550004/commits/2cbf09c4323f5962b96e1abf8e444cc35ba5df85
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tabview/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tabview/default.nix b/pkgs/development/python-modules/tabview/default.nix
index a1a1ffddd957..a3d090ac8684 100644
--- a/pkgs/development/python-modules/tabview/default.nix
+++ b/pkgs/development/python-modules/tabview/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tabview";
   version = "1.4.4";
   pyproject = true;
@@ -15,8 +15,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "TabViewer";
     repo = "tabview";
-    rev = version;
-    sha256 = "1d1l8fhdn3w2zg7wakvlmjmgjh9lh9h5fal1clgyiqmhfix4cn4m";
+    tag = finalAttrs.version;
+    hash = "sha256-lVhGenSw4ugfZYEqV2CCNEH5qqx0T8XP+4IP26BDNLQ=";
   };
 
   build-system = [ setuptools ];
@@ -27,8 +27,8 @@ buildPythonPackage rec {
     description = "Python curses command line CSV and tabular data viewer";
     mainProgram = "tabview";
     homepage = "https://github.com/TabViewer/tabview";
-    changelog = "https://github.com/TabViewer/tabview/blob/main/CHANGELOG.rst";
+    changelog = "https://github.com/TabViewer/tabview/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
