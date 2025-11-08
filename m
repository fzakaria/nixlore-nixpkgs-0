From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sqlalchemy-views: disable
Date: Sat, 08 Nov 2025 16:23:53 +0000
Message-ID: <459796.patch.0ff19621c56e@nixpkgs.nixlore.dev>
In-Reply-To: <459796@nixpkgs.nixlore.dev>
References: <459796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459796/commits/0ff19621c56e145e53a6054e8abd65269c8758a8
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on `imp`, which has been removed in Python 3.12 after being
deprecated in Python 3.4.

https://docs.python.org/3/library/imp.html
---
 pkgs/development/python-modules/sqlalchemy-views/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sqlalchemy-views/default.nix b/pkgs/development/python-modules/sqlalchemy-views/default.nix
index a462e48bfede..650dd3d7845d 100644
--- a/pkgs/development/python-modules/sqlalchemy-views/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-views/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   setuptools,
   sqlalchemy,
   pytestCheckHook,
@@ -12,6 +13,10 @@ buildPythonPackage rec {
   version = "0.3.2";
   format = "setuptools";
 
+  # ModuleNotFoundError: No module named 'imp'
+  # https://docs.python.org/3/library/imp.html
+  disabled = pythonAtLeast "3.12";
+
   src = fetchFromGitHub {
     repo = "sqlalchemy-views";
     owner = "jklukas";
