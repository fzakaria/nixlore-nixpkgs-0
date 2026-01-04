From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/69] python3Packages.strpdatetime: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:43 +0000
Message-ID: <476981.patch.817fe8ac6433@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/817fe8ac64335396bf0d18de48c11975dd886983
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strpdatetime/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/strpdatetime/default.nix b/pkgs/development/python-modules/strpdatetime/default.nix
index 39322938e73f..e41f18c13011 100644
--- a/pkgs/development/python-modules/strpdatetime/default.nix
+++ b/pkgs/development/python-modules/strpdatetime/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "strpdatetime";
   version = "0.4.1";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "RhetTbull";
     repo = "strpdatetime";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-p/iLq+x+dRW2QPva/VEA9emtxb0k3hnL91l1itTsYSc=";
   };
 
@@ -32,8 +32,8 @@ buildPythonPackage rec {
   meta = {
     description = "Parse strings into Python datetime objects";
     license = lib.licenses.psfl;
-    changelog = "https://github.com/RhetTbull/strpdatetime/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/RhetTbull/strpdatetime/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     homepage = "https://github.com/RhetTbull/strpdatetime";
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
