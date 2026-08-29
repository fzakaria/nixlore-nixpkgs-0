From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] pre-commit: remove duplicate pytestCheckHook
Date: Sat, 29 Aug 2026 17:01:55 +0000
Message-ID: <557750.patch.b855569f91d4@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/b855569f91d4efd1c3d3e9e9d8bb9a99afb56089
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytestCheckHook is already provided by the Python test inputs, so
listing it explicitly runs the test suite twice.
---
 pkgs/by-name/pr/pre-commit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 23e6bc7623f2..d6d2e7051b97 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -68,7 +68,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytest-env
     pytest-forked
     pytest-xdist
-    pytestCheckHook
     re-assert
   ])
   ++ lib.optionals (!i686Linux) [
