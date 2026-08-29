From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] pre-commit: remove stale test virtualenv
Date: Sat, 29 Aug 2026 17:01:56 +0000
Message-ID: <557750.patch.a3cb4dfbf1a8@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/a3cb4dfbf1a8a321b9002fab9e477bc03d8c0488
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 2c7af95567179 removed the editable install which required this
test virtualenv.
---
 pkgs/by-name/pr/pre-commit/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index d6d2e7051b97..97e441851ab6 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -108,13 +108,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ''
   + ''
     git init -b master
-
-    python -m venv --system-site-packages venv
-    source "$PWD/venv/bin/activate"
-  '';
-
-  postCheck = ''
-    deactivate
   '';
 
   disabledTests = [
