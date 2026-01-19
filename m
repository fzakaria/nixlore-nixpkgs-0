From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.samsungtvws: 2.7.2 -> 3.0.3
Date: Mon, 19 Jan 2026 21:49:44 +0000
Message-ID: <481771.patch.2e2b96f3e72d@nixpkgs.nixlore.dev>
In-Reply-To: <481771@nixpkgs.nixlore.dev>
References: <481771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481771/commits/2e2b96f3e72d3433c261e2f2e040a8caeec4a199
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xchwarze/samsung-tv-ws-api/compare/v2.7.2...v3.0.3

Changelog: https://github.com/xchwarze/samsung-tv-ws-api/releases/tag/v3.0.3
---
 .../python-modules/samsungtvws/default.nix         | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/samsungtvws/default.nix b/pkgs/development/python-modules/samsungtvws/default.nix
index 3e98ebed75f1..cafd0d420e43 100644
--- a/pkgs/development/python-modules/samsungtvws/default.nix
+++ b/pkgs/development/python-modules/samsungtvws/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build system
   setuptools,
@@ -27,25 +26,16 @@
 
 buildPythonPackage rec {
   pname = "samsungtvws";
-  version = "2.7.2";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xchwarze";
     repo = "samsung-tv-ws-api";
     tag = "v${version}";
-    hash = "sha256-CU59Kg8kSEE71x6wifCKCaVFdaMftodtkrAOpD+qvWY=";
+    hash = "sha256-yxCdcE5N/ZMRAkb0R8TT1jocMre0xv3EzpBXJ6Erkvg=";
   };
 
-  patches = [
-    # https://github.com/xchwarze/samsung-tv-ws-api/pull/159
-    (fetchpatch {
-      name = "replace-async-timeout-with-asyncio.timeout.patch";
-      url = "https://github.com/xchwarze/samsung-tv-ws-api/commit/c5b363aababe0e859cf3aa521a658c83c567f876.patch";
-      hash = "sha256-gEtcqmxy2Til0KYLGwCxRThx9fndqdMbYam5WbzDKOo=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
