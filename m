From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbit-manage: 4.15.0 -> 5.0.0
Date: Mon, 07 Dec 2026 21:46:02 +0000
Message-ID: <598945.patch.62cdc4c6828e@nixpkgs.nixlore.dev>
In-Reply-To: <598945@nixpkgs.nixlore.dev>
References: <598945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598945/commits/62cdc4c6828e8337f7c6cdbf582e1ba0e651ae38
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbit-manage/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbit-manage/package.nix b/pkgs/by-name/qb/qbit-manage/package.nix
index b05796336667..46446a13e6a0 100644
--- a/pkgs/by-name/qb/qbit-manage/package.nix
+++ b/pkgs/by-name/qb/qbit-manage/package.nix
@@ -8,13 +8,13 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qbit-manage";
-  version = "4.15.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "StuffAnThings";
     repo = "qbit_manage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8kBrtOsoWxz6hjjDS/bVfIrxDrIlQD5JNowinOnNUIA=";
+    hash = "sha256-uMMuZkvvvJkQoJQRTI1ofhPRagiTpaFqLqhWjirLGxI=";
   };
 
   pyproject = true;
@@ -26,11 +26,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3Packages; [
     argon2-cffi
+    authlib
     bencode-py
     croniter
     fastapi
+    filelock
     gitpython
+    httpx2
     humanize
+    itsdangerous
     pytimeparse2
     qbittorrent-api
     requests
@@ -41,7 +45,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "authlib"
     "fastapi"
+    "filelock"
+    "httpx2"
     "uvicorn"
   ];
 
