From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qcs-api-client-common: 0.11.8 -> 0.15.0
Date: Thu, 12 Feb 2026 03:35:53 +0000
Message-ID: <489639.patch.bcc940bc1e92@nixpkgs.nixlore.dev>
In-Reply-To: <489639@nixpkgs.nixlore.dev>
References: <489639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489639/commits/bcc940bc1e92685d5a21531ae02da1266f27e35d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rigetti/qcs-api-client-rust/compare/common/v0.11.8...common/v0.15.0

Changelog: https://github.com/rigetti/qcs-api-client-rust/blob/common/v0.15.0/qcs-api-client-common/CHANGELOG-py.md
---
 .../python-modules/qcs-api-client-common/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/qcs-api-client-common/default.nix b/pkgs/development/python-modules/qcs-api-client-common/default.nix
index 8d6f221a3879..d241f7d80576 100644
--- a/pkgs/development/python-modules/qcs-api-client-common/default.nix
+++ b/pkgs/development/python-modules/qcs-api-client-common/default.nix
@@ -9,7 +9,6 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
-  pythonAtLeast,
   rustc,
   rustPlatform,
   syrupy,
@@ -17,22 +16,19 @@
 
 buildPythonPackage rec {
   pname = "qcs-api-client-common";
-  version = "0.11.8";
+  version = "0.15.0";
   pyproject = true;
 
-  # error: the configured Python interpreter version (3.13) is newer than PyO3's maximum supported version (3.12)
-  disabled = pythonAtLeast "3.13";
-
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "qcs-api-client-rust";
     tag = "common/v${version}";
-    hash = "sha256-IJaclIGuLWyTaVnnK1MblSZjIqjaMjLCFfY1CLn6Rao=";
+    hash = "sha256-ksB71Vd9PbKAHll2Y5VrCspsyUyhXwthHl2yVl6MQ7U=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-luLg4VR7Nwm6g1UYckKmN9iy1MvNezYh9g21ADMX/yU=";
+    hash = "sha256-QvMeCzpHGMVjqYs0i3gpzY6Zk4rGiXyTopzaQMLWBcA=";
   };
 
   buildAndTestSubdir = "qcs-api-client-common";
@@ -52,8 +48,6 @@ buildPythonPackage rec {
 
   preCheck = ''
     cd ${buildAndTestSubdir}
-    # import from $out
-    rm -r qcs_api_client_common
   '';
 
   nativeCheckInputs = [
