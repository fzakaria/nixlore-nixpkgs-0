From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.python-telegram-bot: migrate to finalAttrs
Date: Fri, 02 Oct 2026 08:42:37 +0000
Message-ID: <569373.patch.2d218fab74a2@nixpkgs.nixlore.dev>
In-Reply-To: <569373@nixpkgs.nixlore.dev>
References: <569373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569373/commits/2d218fab74a29ef0a2224267ba2e44c92c706201
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-telegram-bot/default.nix     | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index b21d73116ca7..b33ef597ea55 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -21,7 +21,7 @@
   tornado,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-telegram-bot";
   version = "22.8";
   pyproject = true;
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "python-telegram-bot";
     repo = "python-telegram-bot";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-BfNERx2AuzXi7H3NR5jvaaqTQdnSALo2pf4c/Aen+ao=";
   };
 
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     pytest-xdist
     pytestCheckHook
   ]
-  ++ optional-dependencies.all;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pythonImportsCheck = [ "telegram" ];
 
@@ -133,7 +133,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library to interface with the Telegram Bot API";
     homepage = "https://python-telegram-bot.org";
-    changelog = "https://github.com/python-telegram-bot/python-telegram-bot/releases/tag/${src.tag}";
+    changelog = "https://github.com/python-telegram-bot/python-telegram-bot/releases/tag/${finalAttrs.src.tag}";
     license =
       with lib.licenses;
       OR [
@@ -145,4 +145,4 @@ buildPythonPackage rec {
       pingiun
     ];
   };
-}
+})
