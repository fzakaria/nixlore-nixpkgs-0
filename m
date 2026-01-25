From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aioboto3: 15.1.0 -> 15.5.0
Date: Sun, 25 Jan 2026 22:31:10 +0000
Message-ID: <483789.patch.d0fabe01fa41@nixpkgs.nixlore.dev>
In-Reply-To: <483789@nixpkgs.nixlore.dev>
References: <483789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483789/commits/d0fabe01fa410a5504b7705ed639c9c6f1a0f940
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/terricain/aioboto3/compare/v15.1.0...v15.5.0

Changelog: https://github.com/terricain/aioboto3/blob/refs/tags/v15.5.0/CHANGELOG.rst
---
 .../python-modules/aioboto3/boto3-compat.patch    | 15 ---------------
 .../python-modules/aioboto3/default.nix           |  7 ++-----
 2 files changed, 2 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aioboto3/boto3-compat.patch

diff --git a/pkgs/development/python-modules/aioboto3/boto3-compat.patch b/pkgs/development/python-modules/aioboto3/boto3-compat.patch
deleted file mode 100644
index 7f4b2272e509..000000000000
--- a/pkgs/development/python-modules/aioboto3/boto3-compat.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/aioboto3/session.py b/aioboto3/session.py
-index b6c2129..c97eaaf 100644
---- a/aioboto3/session.py
-+++ b/aioboto3/session.py
-@@ -79,7 +79,9 @@ class Session(boto3.session.Session):
- 
-         if any(creds):
-             if self._account_id_set_without_credentials(
--                aws_account_id, aws_access_key_id, aws_secret_access_key
-+                aws_account_id=aws_account_id,
-+                aws_access_key_id=aws_access_key_id,
-+                aws_secret_access_key=aws_secret_access_key
-             ):
-                 raise NoCredentialsError()
- 
diff --git a/pkgs/development/python-modules/aioboto3/default.nix b/pkgs/development/python-modules/aioboto3/default.nix
index 6632580490ed..8f3a56165f65 100644
--- a/pkgs/development/python-modules/aioboto3/default.nix
+++ b/pkgs/development/python-modules/aioboto3/default.nix
@@ -16,19 +16,16 @@
 
 buildPythonPackage rec {
   pname = "aioboto3";
-  version = "15.1.0";
+  version = "15.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "terricain";
     repo = "aioboto3";
     tag = "v${version}";
-    hash = "sha256-H/hAfFyBfeBoR6nW0sv3/AzFPATUl2uJ+JbzNB5xemo=";
+    hash = "sha256-yGKjcZlXs1f72OGX5rUWvfDKZAYU3ZV2RVQnd0InxBQ=";
   };
 
-  # https://github.com/terricain/aioboto3/pull/377
-  patches = [ ./boto3-compat.patch ];
-
   pythonRelaxDeps = [
     "aiobotocore"
   ];
