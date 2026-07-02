From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ax-platform: 1.2.4 -> 1.3.1
Date: Thu, 02 Jul 2026 08:12:49 +0000
Message-ID: <537720.patch.d29f897746e2@nixpkgs.nixlore.dev>
In-Reply-To: <537720@nixpkgs.nixlore.dev>
References: <537720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537720/commits/d29f897746e2fa6c265626549f0df6a34ea3bb74
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/ax/compare/1.2.4...1.3.1

Changelog: https://github.com/facebook/Ax/releases/tag/1.3.1
---
 pkgs/development/python-modules/ax-platform/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index a82550a8de9c..aee136f5c4e8 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -22,6 +22,8 @@
   sympy,
 
   # tests
+  jax,
+  numpyro,
   pyfakefs,
   pytestCheckHook,
   sqlalchemy,
@@ -30,14 +32,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ax-platform";
-  version = "1.2.4";
+  version = "1.3.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "ax";
     tag = finalAttrs.version;
-    hash = "sha256-ZeYoLOPF2D1bk89V5/WO/v0UCtDisbAOOL/Su9sB2Fg=";
+    hash = "sha256-8Q/p74rzMAciNUjaTJtf6duslc3TXT7MIjcHt2sffqI=";
   };
 
   env.ALLOW_BOTORCH_LATEST = "1";
@@ -63,6 +66,8 @@ buildPythonPackage (finalAttrs: {
   ++ botorch.optional-dependencies.pymoo;
 
   nativeCheckInputs = [
+    jax
+    numpyro
     pyfakefs
     pytestCheckHook
     sqlalchemy
