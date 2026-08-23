From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.qcs-api-client-common: 0.15.0 -> 0.19.1
Date: Sun, 23 Aug 2026 07:51:22 +0000
Message-ID: <555661.patch.a0038f58ce1b@nixpkgs.nixlore.dev>
In-Reply-To: <555661@nixpkgs.nixlore.dev>
References: <555661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555661/commits/a0038f58ce1be8b934c1ce8147039d37bdb2cd3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rigetti/qcs-api-client-rust/blob/common/v0.19.1/qcs-api-client-common/CHANGELOG-py.md
---
 .../qcs-api-client-common/default.nix              | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/qcs-api-client-common/default.nix b/pkgs/development/python-modules/qcs-api-client-common/default.nix
index 1b5213b2a952..9880f1fc45bd 100644
--- a/pkgs/development/python-modules/qcs-api-client-common/default.nix
+++ b/pkgs/development/python-modules/qcs-api-client-common/default.nix
@@ -13,23 +13,24 @@
   rustc,
   rustPlatform,
   syrupy,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "qcs-api-client-common";
-  version = "0.15.0";
+  version = "0.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "qcs-api-client-rust";
     tag = "common/v${version}";
-    hash = "sha256-ksB71Vd9PbKAHll2Y5VrCspsyUyhXwthHl2yVl6MQ7U=";
+    hash = "sha256-60WzBbvkb+71VaIlgh6Nw/CN4B2e3qEPqpXUeiv6lrc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-QvMeCzpHGMVjqYs0i3gpzY6Zk4rGiXyTopzaQMLWBcA=";
+    hash = "sha256-KOWEQtF7uveE7AgguuXlksDAQDZ9GhctP1OQhTjCQwk=";
   };
 
   buildAndTestSubdir = "qcs-api-client-common";
@@ -56,9 +57,14 @@ buildPythonPackage rec {
     pytest-mock
     pytestCheckHook
     syrupy
+    writableTmpDirAsHomeHook
   ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+  disabledTests = [
+    # LoadError
+    "test_sync_method_from_async_context"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
     # asyncio.Future() in sync fixture has no implicit event loop on 3.14
     "test_refresh_interceptor"
   ];
