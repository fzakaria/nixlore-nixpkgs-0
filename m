From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.matrix-nio: 0.25.2 -> 0.26.0
Date: Wed, 05 Aug 2026 17:38:16 +0000
Message-ID: <549606.patch.25686ed04f50@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/25686ed04f500c6ad2a7b9a14b095e0a86d0b3dd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/poljar/matrix-nio/compare/0.25.2...0.26.0

Changelog: https://github.com/poljar/matrix-nio/blob/0.26.0/CHANGELOG.md
---
 .../matrix-nio/allow-tests-without-olm.patch  | 19 ++++++-------------
 .../python-modules/matrix-nio/default.nix     | 11 ++---------
 2 files changed, 8 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/matrix-nio/allow-tests-without-olm.patch b/pkgs/development/python-modules/matrix-nio/allow-tests-without-olm.patch
index 392f163e4be9..d6ef2db36222 100644
--- a/pkgs/development/python-modules/matrix-nio/allow-tests-without-olm.patch
+++ b/pkgs/development/python-modules/matrix-nio/allow-tests-without-olm.patch
@@ -1,8 +1,8 @@
 diff --git a/tests/async_client_test.py b/tests/async_client_test.py
-index b0f7a5a..2494fc6 100644
+index 2a3c817..e24b11b 100644
 --- a/tests/async_client_test.py
 +++ b/tests/async_client_test.py
-@@ -140,7 +140,10 @@ from nio.api import (
+@@ -141,7 +141,10 @@ from nio.api import (
      ThreadInclusion,
  )
  from nio.client.async_client import connect_wrapper, on_request_chunk_sent
@@ -15,24 +15,17 @@ index b0f7a5a..2494fc6 100644
  
  BASE_URL_V1 = f"https://example.org{MATRIX_API_PATH_V1}"
 diff --git a/tests/conftest.py b/tests/conftest.py
-index 0c67ee0..6b77e02 100644
+index d9a5f50..2ce4377 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -10,11 +10,17 @@ from conftest_async import (  # noqa: F401
-     async_client_pair_same_user,
-     unauthed_async_client,
+@@ -12,8 +12,11 @@ from conftest_async import (  # noqa: F401
  )
--from olm import Account
-+try:
-+    from olm import Account
-+except ImportError:
-+    pass
  
  from nio import Client, ClientConfig, HttpClient
--from nio.crypto import Olm, OlmDevice
+-from nio.crypto import Olm, OlmAccount, OlmDevice
 -from nio.store import SqliteMemoryStore
 +try:
-+    from nio.crypto import Olm, OlmDevice
++    from nio.crypto import Olm, OlmAccount, OlmDevice
 +    from nio.store import SqliteMemoryStore
 +except ImportError:
 +    pass
diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 915d0f03fdf8..79f4c30e735f 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -45,14 +45,14 @@
 
 buildPythonPackage rec {
   pname = "matrix-nio";
-  version = "0.25.2";
+  version = "0.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "poljar";
     repo = "matrix-nio";
     tag = version;
-    hash = "sha256-ZNYK5D4aDKE+N62A/hPmTphir+UsWvj3BW2EPG1z+R4=";
+    hash = "sha256-bypPBVArN+UnS4Zje603CgJspQsirgkkIHm6juwRigc=";
   };
 
   patches = [
@@ -60,13 +60,6 @@ buildPythonPackage rec {
     ./allow-tests-without-olm.patch
   ];
 
-  postPatch = ''
-    # Fix yarl compat about url normalization
-    substituteInPlace tests/async_client_test.py \
-      --replace-fail "?&" "?"
-
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
