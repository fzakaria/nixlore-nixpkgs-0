From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-gnupg: 0.5.6 -> 0.5.7
Date: Wed, 14 Oct 2026 20:42:02 +0000
Message-ID: <574137.patch.5d69a3d224c6@nixpkgs.nixlore.dev>
In-Reply-To: <574137@nixpkgs.nixlore.dev>
References: <574137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574137/commits/5d69a3d224c604c48e9bf408a9d1ce87298f79c7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vsajip/python-gnupg/compare/0.5.6...0.5.7

Changelog: https://github.com/vsajip/python-gnupg/releases/tag/0.5.7
---
 pkgs/development/python-modules/python-gnupg/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-gnupg/default.nix b/pkgs/development/python-modules/python-gnupg/default.nix
index f10db5422aea..cfabc191f044 100644
--- a/pkgs/development/python-modules/python-gnupg/default.nix
+++ b/pkgs/development/python-modules/python-gnupg/default.nix
@@ -9,17 +9,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-gnupg";
-  version = "0.5.6";
+  version = "0.5.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vsajip";
     repo = "python-gnupg";
     tag = finalAttrs.version;
-    hash = "sha256-ztwITune/rO4c3wUCsw6wBN09jnpWpElgwQx7JCXsVw=";
+    hash = "sha256-xrtE5yKCGDJ6XsyLupOxzXpwW4eV3xb+W6iC/k1Zkj0=";
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools >= 68,<75' setuptools
+
     substituteInPlace gnupg.py \
       --replace "gpgbinary='gpg'" "gpgbinary='${lib.getExe gnupg}'"
     substituteInPlace test_gnupg.py \
