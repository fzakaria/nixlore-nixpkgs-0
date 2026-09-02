From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/93] python3Packages.google-nest-sdm: 9.1.2 -> 9.2.1
Date: Wed, 02 Sep 2026 20:39:51 +0000
Message-ID: <559280.patch.20cc040a0d47@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/20cc040a0d47cef85f86286ec473e51e70a90a94
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/python-google-nest-sdm/compare/9.1.2...9.2.1

Changelog: https://github.com/allenporter/python-google-nest-sdm/releases/tag/9.2.1
---
 .../python-modules/google-nest-sdm/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/google-nest-sdm/default.nix b/pkgs/development/python-modules/google-nest-sdm/default.nix
index fabddc2270e7..f3dd373fa161 100644
--- a/pkgs/development/python-modules/google-nest-sdm/default.nix
+++ b/pkgs/development/python-modules/google-nest-sdm/default.nix
@@ -2,8 +2,8 @@
   lib,
   aiohttp,
   buildPythonPackage,
-  coreutils,
   fetchFromGitHub,
+  freezegun,
   google-auth,
   google-auth-oauthlib,
   google-cloud-pubsub,
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-nest-sdm";
-  version = "9.1.2";
+  version = "9.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "python-google-nest-sdm";
     tag = finalAttrs.version;
-    hash = "sha256-yElmh+ajNVbjhsnNsUtQ3mJw9fvJtXqgS58iow+Nwi8=";
+    hash = "sha256-cFTcLWHHSJOEvpx9YwKZ1FW87P4VvvNTO3j3b0F5y1M=";
   };
 
   build-system = [ setuptools ];
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
-    coreutils
+    freezegun
     pytest-aiohttp
     pytest-asyncio
     pytestCheckHook
