From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: 6.28.0 -> 6.29.1
Date: Thu, 16 Jul 2026 04:21:02 +0000
Message-ID: <542462.patch.00c42e1c54f3@nixpkgs.nixlore.dev>
In-Reply-To: <542462@nixpkgs.nixlore.dev>
References: <542462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542462/commits/00c42e1c54f36f00efa3275a879de56870c5da5b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/co/codechecker/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index f4c5a44d4d8b..e5f95d7398f5 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch,
   fetchPypi,
   makeWrapper,
   python313Packages,
@@ -18,18 +19,19 @@
 # https://github.com/Ericsson/codechecker/issues/4773
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "codechecker";
-  version = "6.28.0";
+  version = "6.29.1";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-wxV+/hzsk7RrzWTXNz5HyweYdFFI1upNS508QRPCefo=";
+    hash = "sha256-0D8eO+UumjZXh/t00IUcBLtUUwXJINbFaUG+svkOScQ=";
   };
 
   build-system = with python313Packages; [
     setuptools
+    types-setuptools
   ];
 
   dependencies = with python313Packages; [
@@ -50,6 +52,8 @@ python313Packages.buildPythonApplication (finalAttrs: {
     types-pyyaml
     sarif-tools
     types-psutil
+    types-lxml
+    prettytable
   ];
 
   pythonRelaxDeps = true;
