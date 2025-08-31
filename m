From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysnooz: fix tests
Date: Sun, 31 Aug 2025 19:32:47 +0000
Message-ID: <438994.patch.2493853e5982@nixpkgs.nixlore.dev>
In-Reply-To: <438994@nixpkgs.nixlore.dev>
References: <438994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438994/commits/2493853e5982ea8fe5aee6484a6259738268a2b8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With more recent versions of pytest-asyncio most tests fail with

    fixture 'event_loop' not found
---
 pkgs/development/python-modules/pysnooz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysnooz/default.nix b/pkgs/development/python-modules/pysnooz/default.nix
index 5edc25c0c78d..a556a54ce599 100644
--- a/pkgs/development/python-modules/pysnooz/default.nix
+++ b/pkgs/development/python-modules/pysnooz/default.nix
@@ -9,7 +9,7 @@
   freezegun,
   home-assistant-bluetooth,
   poetry-core,
-  pytest-asyncio,
+  pytest-asyncio_0,
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
@@ -55,7 +55,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     freezegun
-    pytest-asyncio
+    pytest-asyncio_0
     pytest-cov-stub
     pytest-mock
     pytestCheckHook
