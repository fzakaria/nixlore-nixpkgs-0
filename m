From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yalexs: 9.2.13 -> 9.2.14
Date: Sat, 28 Nov 2026 09:50:50 +0000
Message-ID: <594524.patch.71caa3ad7875@nixpkgs.nixlore.dev>
In-Reply-To: <594524@nixpkgs.nixlore.dev>
References: <594524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594524/commits/71caa3ad787577f0f3d441e6f9b7084e241332c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Yale-Libs/yalexs/releases/tag/v9.2.14
---
 .../python-modules/yalexs/456.patch           | 22 -------------------
 .../python-modules/yalexs/default.nix         |  9 ++------
 2 files changed, 2 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/yalexs/456.patch

diff --git a/pkgs/development/python-modules/yalexs/456.patch b/pkgs/development/python-modules/yalexs/456.patch
deleted file mode 100644
index 841362a33484..000000000000
--- a/pkgs/development/python-modules/yalexs/456.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From fb6776fb7c53656f129042f67d73a13880bcced7 Mon Sep 17 00:00:00 2001
-From: Jamie Magee <jamie.magee@gmail.com>
-Date: Mon, 5 Oct 2026 16:22:12 -0700
-Subject: [PATCH] fix: remove padding from refresh token fixture
-
----
- tests/test_authenticator_async.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/test_authenticator_async.py b/tests/test_authenticator_async.py
-index dccc8681..2e24614e 100644
---- a/tests/test_authenticator_async.py
-+++ b/tests/test_authenticator_async.py
-@@ -119,7 +119,7 @@ async def test_async_refresh_token(self, mock_aioresponses):
-         authenticator = await self._async_create_authenticator_async(mock_aioresponses)
-         await authenticator.async_authenticate()
- 
--        token = "e30=.eyJleHAiOjEzMzd9.e30="
-+        token = "e30.eyJleHAiOjEzMzd9.e30"
-         mock_aioresponses.get(
-             ApiCommon(DEFAULT_BRAND).get_brand_url(API_GET_HOUSES_URL),
-             body=token,
diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index 1070ed4277b8..8efb7e6c419f 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -23,21 +23,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yalexs";
-  version = "9.2.13";
+  version = "9.2.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Yale-Libs";
     repo = "yalexs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KJgXxefAkFI6AmIkd6B2O7Iw017UPd/SV7AxV+JOkwM=";
+    hash = "sha256-qmNTEHki0c0wpsKAr/oKLDluFs6Md18SXbq8WZapMB4=";
   };
 
-  patches = [
-    # remove padding from refresh token fixture
-    ./456.patch
-  ];
-
   build-system = [ poetry-core ];
 
   pythonRelaxDeps = [ "aiohttp" ];
