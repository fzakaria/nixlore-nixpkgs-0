From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.alexapy: modernize
Date: Mon, 24 Nov 2025 09:29:03 +0000
Message-ID: <464507.patch.64459e9695a6@nixpkgs.nixlore.dev>
In-Reply-To: <464507@nixpkgs.nixlore.dev>
References: <464507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464507/commits/64459e9695a6737663f7da32a9946081ab69fe24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/alexapy/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index 477ba8cf6d35..7c59b78ba345 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -11,7 +11,6 @@
   fetchFromGitLab,
   poetry-core,
   pyotp,
-  pythonOlder,
   requests,
   simplejson,
   yarl,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "1.29.10";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
@@ -59,7 +56,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python Package for controlling Alexa devices (echo dot, etc) programmatically";
     homepage = "https://gitlab.com/keatontaylor/alexapy";
-    changelog = "https://gitlab.com/keatontaylor/alexapy/-/blob/v${version}/CHANGELOG.md";
+    changelog = "https://gitlab.com/keatontaylor/alexapy/-/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
