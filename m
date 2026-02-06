From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.cadwyn: 5.6.1 -> 6.0.1
Date: Fri, 06 Feb 2026 16:14:08 +0000
Message-ID: <487673.patch.45cc76d7f991@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/45cc76d7f991f41b18d27936068d730621df4cb2
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zmievsa/cadwyn/releases/tag/6.0.1
---
 pkgs/development/python-modules/cadwyn/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
index 34fc2f74030e..fcf64ad1879d 100644
--- a/pkgs/development/python-modules/cadwyn/default.nix
+++ b/pkgs/development/python-modules/cadwyn/default.nix
@@ -25,16 +25,16 @@
   pythonAtLeast,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cadwyn";
-  version = "5.6.1";
-  format = "pyproject";
+  version = "6.0.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zmievsa";
     repo = "cadwyn";
-    tag = version;
-    hash = "sha256-VVi79c/Y1mu520H/7gy9lGdBIVuKsYedU49P501NQao=";
+    tag = finalAttrs.version;
+    hash = "sha256-wvwR4JCPvWoWSdkK61oDmQWNq2UnDZMRlWxo1GLznjk=";
   };
 
   disabled = pythonAtLeast "3.14";
@@ -69,8 +69,8 @@ buildPythonPackage rec {
   meta = {
     description = "Production-ready community-driven modern Stripe-like API versioning in FastAPI";
     homepage = "https://github.com/zmievsa/cadwyn";
-    changelog = "https://github.com/zmievsa/cadwyn/releases/tag/${version}";
+    changelog = "https://github.com/zmievsa/cadwyn/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ taranarmo ];
   };
-}
+})
