From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] khard: Revert "fix build failure caused by sphinx"
Date: Thu, 02 Apr 2026 20:04:42 +0000
Message-ID: <506111.patch.d918c048fa2a@nixpkgs.nixlore.dev>
In-Reply-To: <506111@nixpkgs.nixlore.dev>
References: <506111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506111/commits/d918c048fa2adc21610de361bad3ad47dfd0c948
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 34498212d4dac9f81789a98d7a892c041fbf8222, per
comments here:

- https://github.com/NixOS/nixpkgs/pull/504616
---
 pkgs/by-name/kh/khard/khard-sphinx.patch | 13 -------------
 pkgs/by-name/kh/khard/package.nix        |  2 --
 2 files changed, 15 deletions(-)
 delete mode 100644 pkgs/by-name/kh/khard/khard-sphinx.patch

diff --git a/pkgs/by-name/kh/khard/khard-sphinx.patch b/pkgs/by-name/kh/khard/khard-sphinx.patch
deleted file mode 100644
index b35b6599dcfe..000000000000
--- a/pkgs/by-name/kh/khard/khard-sphinx.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff '--color=auto' -u -r khard-0.20.1/doc/source/conf.py new/doc/source/conf.py
---- khard-0.20.1/doc/source/conf.py	2025-07-29 04:47:18.000000000 +0800
-+++ new/doc/source/conf.py	2026-03-29 12:53:42.904389827 +0800
-@@ -52,8 +52,8 @@
-     'sphinx.ext.autodoc',  # https://pypi.org/project/sphinx-autodoc-typehints/
-     'sphinx.ext.autosectionlabel',
-     'sphinx.ext.todo',
--    'sphinx_autodoc_typehints',  # https://pypi.org/project/sphinx-autodoc-typehints/
-     'sphinxarg.ext',
-+    'sphinx_autodoc_typehints',  # https://pypi.org/project/sphinx-autodoc-typehints/
- ]
- 
- autoapi_type = 'python'
diff --git a/pkgs/by-name/kh/khard/package.nix b/pkgs/by-name/kh/khard/package.nix
index 81e15643c02f..dff54ca96191 100644
--- a/pkgs/by-name/kh/khard/package.nix
+++ b/pkgs/by-name/kh/khard/package.nix
@@ -15,8 +15,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-s+W/rfa11+jxaNDDIMdLlU5NDvQZSyh5EUD+V3pI+Ug=";
   };
 
-  patches = [ ./khard-sphinx.patch ];
-
   build-system = with python3.pkgs; [
     setuptools
     setuptools-scm
