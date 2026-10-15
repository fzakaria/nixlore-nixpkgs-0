From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic-settings: 2.14.2 -> 2.16.0
Date: Thu, 15 Oct 2026 16:29:24 +0000
Message-ID: <574521.patch.1dd745cc0b09@nixpkgs.nixlore.dev>
In-Reply-To: <574521@nixpkgs.nixlore.dev>
References: <574521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574521/commits/1dd745cc0b092320f97522b296f5daf2e33897ec
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/pydantic-settings/compare/v2.14.2...v2.16.0
---
 .../python-modules/pydantic-settings/default.nix          | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
index db68a58f7c94..c0dc797e1d6c 100644
--- a/pkgs/development/python-modules/pydantic-settings/default.nix
+++ b/pkgs/development/python-modules/pydantic-settings/default.nix
@@ -8,19 +8,21 @@
   pytest9_0CheckHook,
   pytest-examples,
   pytest-mock,
+  typing-extensions,
+  typing-inspection,
 }:
 
 let
   self = buildPythonPackage rec {
     pname = "pydantic-settings";
-    version = "2.14.2";
+    version = "2.16.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "pydantic";
       repo = "pydantic-settings";
       tag = "v${version}";
-      hash = "sha256-7h0Jr/0qGJmve6fav9hKR1npDz29zD6Cci8h1TmuK4M=";
+      hash = "sha256-R8XXkBs0fVMedhGte4Bt0BHcpKCKDO8unThOjXFmeAs=";
     };
 
     build-system = [ hatchling ];
@@ -28,6 +30,8 @@ let
     dependencies = [
       pydantic
       python-dotenv
+      typing-extensions
+      typing-inspection
     ];
 
     pythonImportsCheck = [ "pydantic_settings" ];
