From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.ast-grep-py: correct patching
Date: Wed, 05 Aug 2026 16:05:03 +0000
Message-ID: <549573.patch.e3e6337eb120@nixpkgs.nixlore.dev>
In-Reply-To: <549573@nixpkgs.nixlore.dev>
References: <549573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549573/commits/e3e6337eb1207cc8d07a0bd36873173576f94f31
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ast-grep-py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ast-grep-py/default.nix b/pkgs/development/python-modules/ast-grep-py/default.nix
index e42eb3e754fc..0c25f4921500 100644
--- a/pkgs/development/python-modules/ast-grep-py/default.nix
+++ b/pkgs/development/python-modules/ast-grep-py/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage {
     maturinBuildHook
   ];
 
-  prePatch = ''
+  postPatch = ''
     substituteInPlace ./crates/pyo3/tests/test_register_lang.py \
       --replace-fail '../..' ${ast-grep.src}
   '';
