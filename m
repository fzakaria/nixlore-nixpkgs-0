From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.simpleeval: migrate to finalAttrs
Date: Fri, 20 Mar 2026 02:15:43 +0000
Message-ID: <501503.patch.de3c8e1b980a@nixpkgs.nixlore.dev>
In-Reply-To: <501503@nixpkgs.nixlore.dev>
References: <501503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501503/commits/de3c8e1b980ae13d58bb62d5475d48b02266d364
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simpleeval/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/simpleeval/default.nix b/pkgs/development/python-modules/simpleeval/default.nix
index a04302f4dfb4..1590eb4bd2f6 100644
--- a/pkgs/development/python-modules/simpleeval/default.nix
+++ b/pkgs/development/python-modules/simpleeval/default.nix
@@ -6,7 +6,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "simpleeval";
   version = "1.0.7";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "danthedeckie";
     repo = "simpleeval";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-w3Ukb1W5DV9LVcV4IyraBsaFjOgoOoxzQ62N3BBxk1M=";
   };
 
@@ -29,8 +29,8 @@ buildPythonPackage rec {
   meta = {
     description = "Simple, safe single expression evaluator library";
     homepage = "https://github.com/danthedeckie/simpleeval";
-    changelog = "https://github.com/danthedeckie/simpleeval/releases/tag/${src.tag}";
+    changelog = "https://github.com/danthedeckie/simpleeval/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ johbo ];
   };
-}
+})
