From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python313Packages.slack-sdk: 3.35.0 -> 3.36.0
Date: Thu, 24 Jul 2025 02:08:52 +0000
Message-ID: <427942.patch.c0eba01f62cb@nixpkgs.nixlore.dev>
In-Reply-To: <427942@nixpkgs.nixlore.dev>
References: <427942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427942/commits/c0eba01f62cb69cda1d818f028fd0af90ce815c8
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/slackapi/python-slack-sdk/releases/tag/v3.36.0
---
 .../python-modules/slack-sdk/default.nix            | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 6093778bd751..143314a61700 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -6,7 +6,6 @@
   boto3,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   moto,
   pytest-asyncio,
   pytestCheckHook,
@@ -19,24 +18,16 @@
 
 buildPythonPackage rec {
   pname = "slack-sdk";
-  version = "3.35.0";
+  version = "3.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "python-slack-sdk";
     tag = "v${version}";
-    hash = "sha256-yjYpALyHSTLQSuwd6xth7nqfi3m1C9tqnWrrVRmI220=";
+    hash = "sha256-Y6w4osSpirBjxPdZRlODwEAWd4Z+sPHrr7alVl/6mPA=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-aiohttp-test_init_with_loop.patch";
-      url = "https://github.com/slackapi/python-slack-sdk/pull/1697.patch";
-      hash = "sha256-rHaJBH/Yxm3Sz/jmzc4G1pVJJXz0PL2880bz5n7w3ck=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   optional-dependencies.optional = [
