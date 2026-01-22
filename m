From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jishaku: use finalAttrs
Date: Thu, 22 Jan 2026 22:55:47 +0000
Message-ID: <482837.patch.6afec1b95c15@nixpkgs.nixlore.dev>
In-Reply-To: <482837@nixpkgs.nixlore.dev>
References: <482837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482837/commits/6afec1b95c15a536f5ba09740508629ba4f0131f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jishaku/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
index 7349d531be2c..582b1a306064 100644
--- a/pkgs/development/python-modules/jishaku/default.nix
+++ b/pkgs/development/python-modules/jishaku/default.nix
@@ -13,7 +13,7 @@
   pytest-asyncio,
   typing-extensions,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jishaku";
   version = "2.6.3";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Gorialis";
     repo = "jishaku";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-8kSdzrut7LYjglpHc5dToOIQTrPsW4lVAeIWY4rzdmU=";
   };
 
@@ -55,9 +55,9 @@ buildPythonPackage rec {
   meta = {
     description = "Debugging and testing cog for discord.py bots";
     homepage = "https://jishaku.readthedocs.io/en/latest";
-    changelog = "https://github.com/Gorialis/jishaku/releases/tag/${src.tag}";
+    changelog = "https://github.com/Gorialis/jishaku/releases/tag/${finalAttrs.src.tag}";
     maintainers = [ ];
     mainProgram = "jishaku";
     license = lib.licenses.mit;
   };
-}
+})
