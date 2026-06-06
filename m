From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.base58check: modernize
Date: Sat, 06 Jun 2026 08:03:31 +0000
Message-ID: <528696.patch.77a78f73d131@nixpkgs.nixlore.dev>
In-Reply-To: <528696@nixpkgs.nixlore.dev>
References: <528696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528696/commits/77a78f73d1314fac6a4053d09f806eb67437d576
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/base58check/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/base58check/default.nix b/pkgs/development/python-modules/base58check/default.nix
index 4087df653f45..378f7f84fc1b 100644
--- a/pkgs/development/python-modules/base58check/default.nix
+++ b/pkgs/development/python-modules/base58check/default.nix
@@ -6,17 +6,19 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "base58check";
   version = "1.0.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   build-system = [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "joeblackwaslike";
     repo = "base58check";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Tig6beLRDsXC//x4+t/z2BGaJQWzcP0J+QEKx3D0rhs=";
   };
 
@@ -30,4 +32,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
