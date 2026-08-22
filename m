From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Revert "python3Packages.nsapi: 3.1.3 -> 3.2.1"
Date: Sat, 22 Aug 2026 00:30:17 +0000
Message-ID: <555258.patch.2cf3f2312db2@nixpkgs.nixlore.dev>
In-Reply-To: <555258@nixpkgs.nixlore.dev>
References: <555258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555258/commits/2cf3f2312db211da8ffe8d1127f62693248c92a2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ef71d13a4780fbc2a4ff104b41ced1f0e742d25c.

Breaks tests.home-assistant-components.nederlandse_spoorwegen.
---
 pkgs/development/python-modules/nsapi/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nsapi/default.nix b/pkgs/development/python-modules/nsapi/default.nix
index d14e9091201c..e404e9d524b9 100644
--- a/pkgs/development/python-modules/nsapi/default.nix
+++ b/pkgs/development/python-modules/nsapi/default.nix
@@ -2,27 +2,24 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyprojectVersionPatchHook,
   pytz,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "nsapi";
-  version = "3.2.1";
+  version = "3.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aquatix";
     repo = "ns-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eZT6DU68wcEYyoFejECuluzit9MDA269zaKVFWpSuc8=";
+    hash = "sha256-Buhc0643WeX/4ZU/RkzNWiFjfEAJUtNL6uJ98unTnCg=";
   };
 
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [ pyprojectVersionPatchHook ];
-
   dependencies = [ pytz ];
 
   # Project has no tests
