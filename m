From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.aiooui: 0.1.9 -> 0.1.11
Date: Thu, 03 Dec 2026 01:24:37 +0000
Message-ID: <596878.patch.fac4f1beffd4@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/fac4f1beffd4713709d871861e2661040beb7e9d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/aiooui/compare/v0.1.9...v0.1.11

Changelog: https://github.com/Bluetooth-Devices/aiooui/blob/v0.1.11/CHANGELOG.md
---
 pkgs/development/python-modules/aiooui/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/aiooui/default.nix b/pkgs/development/python-modules/aiooui/default.nix
index 5cecd56186b7..326e8f96569e 100644
--- a/pkgs/development/python-modules/aiooui/default.nix
+++ b/pkgs/development/python-modules/aiooui/default.nix
@@ -4,34 +4,28 @@
   fetchFromGitHub,
   poetry-core,
   pytest-asyncio,
+  pytest-codspeed,
   pytest-cov-stub,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "aiooui";
-  version = "0.1.9";
+  version = "0.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "aiooui";
     tag = "v${version}";
-    hash = "sha256-tY8/hb3BpxzKM/IB7anfmqGcXK6FmiuoJVxqpFW1Maw=";
+    hash = "sha256-cHJlKexk20zWGSUbmj7ZEkHwhMWLtSzkOAgf9Y8w7Ng=";
   };
 
-  postPatch = ''
-    # Remove requirements and build part for the OUI data
-    substituteInPlace pyproject.toml \
-      --replace-fail 'script = "build_oui.py"' "" \
-      --replace-fail ", 'requests', 'aiohttp'" "" \
-      --replace-fail '"setuptools>=65.4.1", ' ""
-  '';
-
   build-system = [ poetry-core ];
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-codspeed
     pytest-cov-stub
     pytestCheckHook
   ];
