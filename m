From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.mailsuite: Fix test dependencies
Date: Wed, 23 Sep 2026 18:14:37 +0000
Message-ID: <566282.patch.b5a1dfa65f4a@nixpkgs.nixlore.dev>
In-Reply-To: <566282@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282/commits/b5a1dfa65f4a1eed7d957692de7e12e50e1781fb
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mailsuite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
index 425a4b1a7362..69dceb618d02 100644
--- a/pkgs/development/python-modules/mailsuite/default.nix
+++ b/pkgs/development/python-modules/mailsuite/default.nix
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "mailsuite" ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = finalAttrs.passthru.optional-dependencies.all ++ [
     pytestCheckHook
   ];
 
