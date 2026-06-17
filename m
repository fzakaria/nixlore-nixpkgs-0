From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.pysmi: fix version in pyproject.toml
Date: Wed, 17 Jun 2026 20:52:15 +0000
Message-ID: <532778.patch.4bc8a3b4ac24@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/4bc8a3b4ac24a598f2bdf8dba3481c7a976aa718
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysmi/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pysmi/default.nix b/pkgs/development/python-modules/pysmi/default.nix
index 39ade30d993e..f1171b0b8932 100644
--- a/pkgs/development/python-modules/pysmi/default.nix
+++ b/pkgs/development/python-modules/pysmi/default.nix
@@ -5,6 +5,7 @@
   flit-core,
   jinja2,
   lark,
+  pyprojectVersionPatchHook,
   pysmi,
   pysnmp,
   pytestCheckHook,
@@ -25,6 +26,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ flit-core ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   dependencies = [
     jinja2
     lark
