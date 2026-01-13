From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: remove superfluous pythonOlder
Date: Tue, 13 Jan 2026 13:29:15 +0000
Message-ID: <479684.patch.83df79efc675@nixpkgs.nixlore.dev>
In-Reply-To: <479684@nixpkgs.nixlore.dev>
References: <479684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479684/commits/83df79efc6751de79f1a21b615a3adfc543f50b1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/unwrapped.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 9cee03056d55..6cb9a0cda505 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -27,7 +27,6 @@
   virtualenv,
   xattr,
   tomli,
-  importlib-metadata,
   deepdiff,
   pytestCheckHook,
   httpretty,
@@ -88,9 +87,6 @@ buildPythonPackage rec {
   ++ lib.optionals (pythonOlder "3.11") [
     tomli
   ]
-  ++ lib.optionals (pythonOlder "3.10") [
-    importlib-metadata
-  ]
   ++ cachecontrol.optional-dependencies.filecache
   ++ pbs-installer.optional-dependencies.download
   ++ pbs-installer.optional-dependencies.install;
