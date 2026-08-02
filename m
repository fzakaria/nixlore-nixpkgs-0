From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hass-client: 1.2.3 -> 1.3.0
Date: Sun, 02 Aug 2026 03:18:35 +0000
Message-ID: <548305.patch.cff8685603eb@nixpkgs.nixlore.dev>
In-Reply-To: <548305@nixpkgs.nixlore.dev>
References: <548305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548305/commits/cff8685603ebec65c2b4f55fd2c315fdb56260fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/python-hass-client/compare/1.2.3...1.3.0

Changelog: https://github.com/music-assistant/python-hass-client/releases/tag/1.3.0
---
 .../python-modules/hass-client/default.nix         | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hass-client/default.nix b/pkgs/development/python-modules/hass-client/default.nix
index ba0fdc3aec80..9ec2b892b8ec 100644
--- a/pkgs/development/python-modules/hass-client/default.nix
+++ b/pkgs/development/python-modules/hass-client/default.nix
@@ -7,19 +7,22 @@
   fetchFromGitHub,
   lib,
   orjson,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "hass-client";
-  version = "1.2.3";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "python-hass-client";
     tag = version;
-    hash = "sha256-uCVwxa/KTiOmaexmdeynL2LSqBhDu8Zfre+Nh9Oauiw=";
+    hash = "sha256-mrS3kuG/6ZE02B0Ua10AAAsgVBrEDRJxNfmIHT+EHWw=";
   };
 
   postPatch = ''
@@ -48,8 +51,11 @@ buildPythonPackage rec {
     "hass_client"
   ];
 
-  # upstream has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   meta = {
     changelog = "https://github.com/music-assistant/python-hass-client/releases/tag/${version}";
