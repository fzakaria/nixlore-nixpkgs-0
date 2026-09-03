From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiogram: migrate to finalAttrs
Date: Thu, 03 Sep 2026 04:24:07 +0000
Message-ID: <559369.patch.5155f213820f@nixpkgs.nixlore.dev>
In-Reply-To: <559369@nixpkgs.nixlore.dev>
References: <559369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559369/commits/5155f213820fb8faad5c2e6092b8496c7d8f0591
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiogram/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
index 9cfdedb358e0..d7e21eacf336 100644
--- a/pkgs/development/python-modules/aiogram/default.nix
+++ b/pkgs/development/python-modules/aiogram/default.nix
@@ -26,7 +26,7 @@
   uvloop,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiogram";
   version = "3.31.0";
   pyproject = true;
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aiogram";
     repo = "aiogram";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-bW21mt1Vs4nDHopvd/fW7okRVI124CntXOxv1QCFWaY=";
   };
 
@@ -74,7 +74,7 @@ buildPythonPackage rec {
     pytestCheckHook
     pytz
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pytestFlags = [
     # DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated and slate...
@@ -93,8 +93,8 @@ buildPythonPackage rec {
   meta = {
     description = "Modern and fully asynchronous framework for Telegram Bot API";
     homepage = "https://github.com/aiogram/aiogram";
-    changelog = "https://github.com/aiogram/aiogram/releases/tag/${src.tag}";
+    changelog = "https://github.com/aiogram/aiogram/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sikmir ];
   };
-}
+})
