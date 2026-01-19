From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.certipy-ad: migrate to finalAttrs
Date: Mon, 19 Jan 2026 20:32:57 +0000
Message-ID: <481748.patch.ca6f1385b99e@nixpkgs.nixlore.dev>
In-Reply-To: <481748@nixpkgs.nixlore.dev>
References: <481748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481748/commits/ca6f1385b99e9e2666633afd047a5b64d21224ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certipy-ad/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/certipy-ad/default.nix b/pkgs/development/python-modules/certipy-ad/default.nix
index c31c15bbe9f7..3b40d72e20dc 100644
--- a/pkgs/development/python-modules/certipy-ad/default.nix
+++ b/pkgs/development/python-modules/certipy-ad/default.nix
@@ -19,7 +19,7 @@
   unicrypto,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "certipy-ad";
   version = "5.0.4";
   pyproject = true;
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ly4k";
     repo = "Certipy";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-5STwBpX+8EsgRYMEirvqEhu4oMDs4hf4lDge1ShpKf4=";
   };
 
@@ -69,9 +69,9 @@ buildPythonPackage rec {
   meta = {
     description = "Library and CLI tool to enumerate and abuse misconfigurations in Active Directory Certificate Services";
     homepage = "https://github.com/ly4k/Certipy";
-    changelog = "https://github.com/ly4k/Certipy/releases/tag/${src.tag}";
+    changelog = "https://github.com/ly4k/Certipy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "certipy";
   };
-}
+})
