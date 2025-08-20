From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpy_1: unpin Cython
Date: Wed, 20 Aug 2025 05:18:18 +0000
Message-ID: <435176.patch.c372b7f2f53c@nixpkgs.nixlore.dev>
In-Reply-To: <435176@nixpkgs.nixlore.dev>
References: <435176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435176/commits/c372b7f2f53ca847a607dd11467271c784fa39e9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/1.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/numpy/1.nix b/pkgs/development/python-modules/numpy/1.nix
index 0d040582c883..9e3b3a60d2e8 100644
--- a/pkgs/development/python-modules/numpy/1.nix
+++ b/pkgs/development/python-modules/numpy/1.nix
@@ -94,6 +94,7 @@ buildPythonPackage rec {
       --replace 'py.full_path()' "'python'"
 
     substituteInPlace pyproject.toml \
+      --replace-fail "Cython>=0.29.34,<3.1" Cython \
       --replace-fail "meson-python>=0.15.0,<0.16.0" "meson-python"
   '';
 
