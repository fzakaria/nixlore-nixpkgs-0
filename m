From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.htmltools: modernize
Date: Thu, 27 Aug 2026 00:11:46 +0000
Message-ID: <556863.patch.6a3575cb47d9@nixpkgs.nixlore.dev>
In-Reply-To: <556863@nixpkgs.nixlore.dev>
References: <556863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556863/commits/6a3575cb47d91045401c6b57f20b128cdf36c6f9
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/htmltools/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/htmltools/default.nix b/pkgs/development/python-modules/htmltools/default.nix
index 4c2372809e6d..8ba0631dce63 100644
--- a/pkgs/development/python-modules/htmltools/default.nix
+++ b/pkgs/development/python-modules/htmltools/default.nix
@@ -8,8 +8,7 @@
   pytestCheckHook,
   syrupy,
 }:
-
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "htmltools";
   version = "0.7.0";
   pyproject = true;
@@ -17,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "posit-dev";
     repo = "py-htmltools";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Cs/aft5mghyRnMCeLrCMXRs3c5SmAZ/xPG0s7NBf8Yc=";
   };
 
@@ -40,8 +39,8 @@ buildPythonPackage rec {
   meta = {
     description = "Tools for HTML generation and output";
     homepage = "https://github.com/posit-dev/py-htmltools";
-    changelog = "https://github.com/posit-dev/py-htmltools/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/posit-dev/py-htmltools/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
