From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mkdocs-simple-blog: fix build
Date: Mon, 17 Aug 2026 23:18:49 +0000
Message-ID: <553750.patch.b54294e5fea4@nixpkgs.nixlore.dev>
In-Reply-To: <553750@nixpkgs.nixlore.dev>
References: <553750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553750/commits/b54294e5fea4a1109e7aa656a413bdcd7d7d7501
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-simple-blog/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
index 95b6d7c5c8ad..537614d8f78c 100644
--- a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -5,6 +5,7 @@
   mkdocs,
   poetry-core,
   pytestCheckHook,
+  pyprojectVersionPatchHook,
   pytest-cov-stub,
 }:
 buildPythonPackage rec {
@@ -25,6 +26,8 @@ buildPythonPackage rec {
     mkdocs
   ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
