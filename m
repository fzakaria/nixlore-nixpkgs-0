From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.botorch: 0.17.2 -> 0.18.1
Date: Thu, 02 Jul 2026 08:12:48 +0000
Message-ID: <537720.patch.74b6843fdc0c@nixpkgs.nixlore.dev>
In-Reply-To: <537720@nixpkgs.nixlore.dev>
References: <537720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537720/commits/74b6843fdc0c0e5064fb3e53acf64cf12cb71210
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meta-pytorch/botorch/compare/v0.17.2...v0.18.1

Changelog: https://github.com/meta-pytorch/botorch/blob/v0.18.1/CHANGELOG.md
---
 pkgs/development/python-modules/botorch/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index 827e86b7151a..1cc078b4224a 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -12,8 +12,8 @@
   gpytorch,
   linear-operator,
   multipledispatch,
+  ninja,
   pyre-extensions,
-  pyro-ppl,
   scipy,
   threadpoolctl,
   torch,
@@ -23,20 +23,23 @@
   pymoo,
 
   # tests
+  jax,
+  numpyro,
   pytestCheckHook,
   pythonAtLeast,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "botorch";
-  version = "0.17.2";
+  version = "0.18.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "botorch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KWkRdgOAhWoVRoBn0XvKhTQX3KPHJrzqWoiaKrYzi7o=";
+    hash = "sha256-tUTtImqPlbS8g1oLoTTCCWQbeLwLop13qPjFrQeMtb8=";
   };
 
   build-system = [
@@ -48,8 +51,8 @@ buildPythonPackage (finalAttrs: {
     gpytorch
     linear-operator
     multipledispatch
+    ninja
     pyre-extensions
-    pyro-ppl
     scipy
     threadpoolctl
     torch
@@ -63,6 +66,8 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    jax
+    numpyro
     pytestCheckHook
   ];
 
