From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: 1.15.2 -> 1.15.4
Date: Tue, 27 Oct 2026 23:35:12 +0000
Message-ID: <579849.patch.67c115c7af13@nixpkgs.nixlore.dev>
In-Reply-To: <579849@nixpkgs.nixlore.dev>
References: <579849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579849/commits/67c115c7af13a27b9cff24efd7c853f012093a46
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/turbohtml/compare/1.15.2...1.15.4

Changelog: https://github.com/tox-dev/turbohtml/blob/1.15.4/docs/changelog.rst
---
 pkgs/development/python-modules/turbohtml/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index 4e33faa20626..5aa92da75e87 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -29,14 +29,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "turbohtml";
-  version = "1.15.2";
+  version = "1.15.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "turbohtml";
     tag = finalAttrs.version;
-    hash = "sha256-SpmoeBmvIPt4FUCXSelv+0tmJt+RfmQuh3PQfU9ux9E=";
+    hash = "sha256-A8fo1gLxVFkbejn6zP5w8+2JG3+9zkHC0gk8Lp3/FdE=";
   };
 
   postPatch = ''
@@ -46,6 +46,7 @@ buildPythonPackage (finalAttrs: {
     patchShebangs tools
 
     substituteInPlace pyproject.toml \
+      --replace-fail "\"patchelf>=0.11; sys_platform=='linux'\"," "" \
       --replace-fail 'meson-python>=0.22.1' meson-python
   '';
 
