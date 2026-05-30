From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbit-manage: 4.7.1 -> 4.8.0
Date: Sat, 30 May 2026 18:53:17 +0000
Message-ID: <526081.patch.7fdb2326f00d@nixpkgs.nixlore.dev>
In-Reply-To: <526081@nixpkgs.nixlore.dev>
References: <526081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526081/commits/7fdb2326f00d5e70490112486b2aad6efa597762
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbit-manage/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qb/qbit-manage/package.nix b/pkgs/by-name/qb/qbit-manage/package.nix
index ed704cd2985d..e2014612445e 100644
--- a/pkgs/by-name/qb/qbit-manage/package.nix
+++ b/pkgs/by-name/qb/qbit-manage/package.nix
@@ -6,15 +6,15 @@
   nix-update-script,
   qbit-manage,
 }:
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qbit-manage";
-  version = "4.7.1";
+  version = "4.8.0";
 
   src = fetchFromGitHub {
     owner = "StuffAnThings";
     repo = "qbit_manage";
-    tag = "v${version}";
-    hash = "sha256-+W28F8vI5OLqFd0S6nlqMW/IxJXB4Vl+bCOZAyLGNXY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ime1l/j1DGxtsW6BxEEWnes7hwjfsLd5VU2iIsE1eoU=";
   };
 
   pyproject = true;
@@ -43,7 +43,7 @@ python3Packages.buildPythonApplication rec {
   pythonRelaxDeps = [
     "croniter"
     "fastapi"
-    "gitpython"
+    "qbittorrent-api"
     "requests"
     "uvicorn"
   ];
@@ -66,4 +66,4 @@ python3Packages.buildPythonApplication rec {
     platforms = lib.platforms.all;
     mainProgram = "qbit-manage";
   };
-}
+})
