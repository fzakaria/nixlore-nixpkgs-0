From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click-log: enable tests
Date: Sun, 19 Jul 2026 01:23:53 +0000
Message-ID: <543382.patch.339a5cf6de7d@nixpkgs.nixlore.dev>
In-Reply-To: <543382@nixpkgs.nixlore.dev>
References: <543382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543382/commits/339a5cf6de7d76347f106fc0adf43f2591aa33f4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click-log/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/click-log/default.nix b/pkgs/development/python-modules/click-log/default.nix
index 2a3daa4e370d..b37c2293c082 100644
--- a/pkgs/development/python-modules/click-log/default.nix
+++ b/pkgs/development/python-modules/click-log/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   setuptools,
   click,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -25,6 +26,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "click_log" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     homepage = "https://github.com/click-contrib/click-log/";
     description = "Logging integration for Click";
