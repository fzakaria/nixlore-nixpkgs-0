From: "prophetofxenu" <xenu@prophetofxenu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyedbglib: use tag, support finalAttrs
Date: Fri, 27 Feb 2026 03:11:38 +0000
Message-ID: <494566.patch.f0706e48d665@nixpkgs.nixlore.dev>
In-Reply-To: <494566@nixpkgs.nixlore.dev>
References: <494566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494566/commits/f0706e48d6655b8d96cf7a76469c1853f304755d
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyedbglib/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyedbglib/default.nix b/pkgs/development/python-modules/pyedbglib/default.nix
index e07f2e825b4c..e4beac66ecca 100644
--- a/pkgs/development/python-modules/pyedbglib/default.nix
+++ b/pkgs/development/python-modules/pyedbglib/default.nix
@@ -16,7 +16,7 @@
   mock,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "pyedbglib";
   version = "2.24.2.18";
   pyproject = true;
@@ -24,9 +24,7 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "microchip-pic-avr-tools";
     repo = "pyedbglib";
-    # the repo currently does not tag releases, so using the
-    # commit ID for now
-    rev = "9bbeceba942772ef31b9c059b761460a782313e";
+    tag = finalAttrs.version;
     hash = "sha256-iZB/+JEBy5n1zfajmJmEqRVQ2hPzJD/U85SvmyFiGhc=";
   };
 
@@ -54,4 +52,4 @@ buildPythonPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ prophetofxenu ];
   };
-}
+})
