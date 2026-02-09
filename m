From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poetry: 2.3.1 -> 2.3.2
Date: Mon, 09 Feb 2026 21:34:13 +0000
Message-ID: <488862.patch.ebfb8064fe46@nixpkgs.nixlore.dev>
In-Reply-To: <488862@nixpkgs.nixlore.dev>
References: <488862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488862/commits/ebfb8064fe460719f1171d0f09c809264202cab6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry/compare/2.3.1...2.3.2

Changelog: https://github.com/python-poetry/poetry/blob/2.3.2/CHANGELOG.md
---
 pkgs/by-name/po/poetry/package.nix   |  4 ++--
 pkgs/by-name/po/poetry/unwrapped.nix | 10 ++--------
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
index 749858239819..7fa39a46d5e5 100644
--- a/pkgs/by-name/po/poetry/package.nix
+++ b/pkgs/by-name/po/poetry/package.nix
@@ -18,12 +18,12 @@ let
       # We keep the override around even when the versions match, as
       # it's likely to become relevant again after the next Poetry update.
       poetry-core = super.poetry-core.overridePythonAttrs (old: rec {
-        version = "2.3.0";
+        version = "2.3.1";
         src = fetchFromGitHub {
           owner = "python-poetry";
           repo = "poetry-core";
           tag = version;
-          hash = "sha256-oE0kv6ofe+qBFJq+OrgDIHsaysN+y5D9bIy8IB5n5y8=";
+          hash = "sha256-gGXAPdFnrS/T7xvw8rpzI/7nW0bXdUiZnPeEwDgtWuQ=";
         };
       });
     }
diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 30d1d4d27d96..a08c4c4dd40f 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage rec {
   pname = "poetry";
-  version = "2.3.1";
+  version = "2.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = "poetry";
     tag = version;
-    hash = "sha256-JhSseoXoNc4NZ/fuvf3ztQD6MhyaErE2pqmLLeBf0ak=";
+    hash = "sha256-zJ7HA/NNBh9gy0WUXTxKBUsC74Yt+ANZuBxMrQrS6XU=";
   };
 
   build-system = [
@@ -55,12 +55,6 @@ buildPythonPackage rec {
     installShellFiles
   ];
 
-  pythonRelaxDeps = [
-    "dulwich"
-    "keyring"
-    "pbs-installer"
-  ];
-
   dependencies = [
     build
     cachecontrol
