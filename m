From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/65] python3Packages.graphql-relay: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:42 +0000
Message-ID: <481065.patch.91d4eba9097a@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/91d4eba9097a4f3da9352002c92eb5f7cb160d2c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphql-relay/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/graphql-relay/default.nix b/pkgs/development/python-modules/graphql-relay/default.nix
index 8d414efe7fa3..a007d735ca66 100644
--- a/pkgs/development/python-modules/graphql-relay/default.nix
+++ b/pkgs/development/python-modules/graphql-relay/default.nix
@@ -3,14 +3,11 @@
   buildPythonPackage,
   fetchPypi,
 
-  pythonOlder,
-
   # build
   poetry-core,
 
   # runtime
   graphql-core,
-  typing-extensions,
 
   # tests
   pytest-asyncio,
@@ -41,7 +38,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ poetry-core ];
 
-  propagatedBuildInputs = [ graphql-core ] ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  propagatedBuildInputs = [ graphql-core ];
 
   nativeCheckInputs = [
     pytest-asyncio
