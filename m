From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tlv8: modernize
Date: Sun, 30 Aug 2026 13:43:23 +0000
Message-ID: <558035.patch.c92e457a2f0c@nixpkgs.nixlore.dev>
In-Reply-To: <558035@nixpkgs.nixlore.dev>
References: <558035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558035/commits/c92e457a2f0c9eb9017499bc9132bd445c7d66dd
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlv8/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tlv8/default.nix b/pkgs/development/python-modules/tlv8/default.nix
index c75e04f257af..0410c0de31d6 100644
--- a/pkgs/development/python-modules/tlv8/default.nix
+++ b/pkgs/development/python-modules/tlv8/default.nix
@@ -6,17 +6,19 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tlv8";
   version = "0.10.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   # pypi does not contain test files
   src = fetchFromGitHub {
     owner = "jlusiardi";
     repo = "tlv8_python";
-    rev = "v${version}";
-    sha256 = "sha256-G35xMFYasKD3LnGi9q8wBmmFvqgtg0HPdC+y82nxRWA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G35xMFYasKD3LnGi9q8wBmmFvqgtg0HPdC+y82nxRWA=";
   };
 
   build-system = [ setuptools ];
@@ -36,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jojosch ];
   };
-}
+})
