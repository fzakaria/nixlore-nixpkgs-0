From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.py-evm: enable Python 3.14 build
Date: Wed, 29 Jul 2026 09:28:25 +0000
Message-ID: <547026.patch.8977d9555104@nixpkgs.nixlore.dev>
In-Reply-To: <547026@nixpkgs.nixlore.dev>
References: <547026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547026/commits/8977d95551046feea77bb0ff88869d1bc789823c
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-evm/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/py-evm/default.nix b/pkgs/development/python-modules/py-evm/default.nix
index ea9f490bfb62..a79e143c2262 100644
--- a/pkgs/development/python-modules/py-evm/default.nix
+++ b/pkgs/development/python-modules/py-evm/default.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   # python module stuff
   buildPythonPackage,
-  pythonAtLeast,
   setuptools,
   # dependencies
   cached-property,
@@ -30,9 +29,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.12.1-beta.1";
   pyproject = true;
 
-  # py-evm project has been archived by upstream; its support should be deprecated from "3.14".
-  disabled = pythonAtLeast "3.14";
-
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "py-evm";
