From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] devpi-server: use setuptools_80
Date: Mon, 14 Sep 2026 07:12:42 +0000
Message-ID: <563117.patch.346ef50cbaa3@nixpkgs.nixlore.dev>
In-Reply-To: <563117@nixpkgs.nixlore.dev>
References: <563117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563117/commits/346ef50cbaa3837f9b809a8e6c48455b2432ee9d
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes 'setuptools<=81 not satisfied by version 83.0.0'
---
 pkgs/by-name/de/devpi-server/unwrapped.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devpi-server/unwrapped.nix b/pkgs/by-name/de/devpi-server/unwrapped.nix
index f86216a37921..a2dff27c8159 100644
--- a/pkgs/by-name/de/devpi-server/unwrapped.nix
+++ b/pkgs/by-name/de/devpi-server/unwrapped.nix
@@ -5,7 +5,7 @@
   versionCheckHook,
 
   # build-system
-  setuptools,
+  setuptools_80,
 
   # dependencies
   aiohttp,
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/server";
 
   build-system = [
-    setuptools
+    setuptools_80
   ];
 
   dependencies = [
@@ -79,7 +79,7 @@ buildPythonPackage (finalAttrs: {
     py
     pyramid
     repoze-lru
-    setuptools
+    setuptools_80
     strictyaml
     waitress
   ]
