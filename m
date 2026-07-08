From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-beam: 2.74.0 -> 2.75.0
Date: Wed, 08 Jul 2026 06:58:41 +0000
Message-ID: <539484.patch.b11b8f67a5e1@nixpkgs.nixlore.dev>
In-Reply-To: <539484@nixpkgs.nixlore.dev>
References: <539484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539484/commits/b11b8f67a5e16a0f1e0555c474b0a33365ea2fe7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/beam/compare/v2.74.0...v2.75.0

Changelog: https://github.com/apache/beam/blob/v2.75.0/CHANGES.md
---
 pkgs/development/python-modules/apache-beam/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 121ac7c9d1ef..a3c834e0e751 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -66,7 +66,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apache-beam";
-  version = "2.74.0";
+  version = "2.75.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -74,13 +74,15 @@ buildPythonPackage (finalAttrs: {
     owner = "apache";
     repo = "beam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-30abjaQFYNQ798GhS+MRMDkBbgsJyr6CYb9ymENLrfA=";
+    hash = "sha256-jlY46uVYECZGrT4hCd2eo6QoM4zUm+veGcgcPsHdD5A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/sdks/python";
 
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace-fail "distlib==0.4.2" "distlib" \
+      --replace-fail "cython>=3.2.5,<4" "cython" \
       --replace-fail "==" ">="
 
     substituteInPlace setup.py \
