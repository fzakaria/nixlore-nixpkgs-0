From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apischema: disable under Python 3.14
Date: Thu, 08 Jan 2026 23:42:27 +0000
Message-ID: <478230.patch.5c00f5271994@nixpkgs.nixlore.dev>
In-Reply-To: <478230@nixpkgs.nixlore.dev>
References: <478230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478230/commits/5c00f5271994ea818a1ade3123101b94a1eb0047
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apischema/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apischema/default.nix b/pkgs/development/python-modules/apischema/default.nix
index d1d823590fce..e3c2c235c596 100644
--- a/pkgs/development/python-modules/apischema/default.nix
+++ b/pkgs/development/python-modules/apischema/default.nix
@@ -5,7 +5,7 @@
   graphql-core,
   pytest-asyncio,
   pytest8_3CheckHook,
-  pythonOlder,
+  pythonAtLeast,
   setuptools,
 }:
 
@@ -14,7 +14,8 @@ buildPythonPackage rec {
   version = "0.18.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  # Hasn't been updated in two years
+  disabled = pythonAtLeast "3.14";
 
   src = fetchFromGitHub {
     owner = "wyfo";
