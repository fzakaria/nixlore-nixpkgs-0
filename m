From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/69] python3Packages.rich-theme-manager: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:37 +0000
Message-ID: <476981.patch.cbf610197ff4@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/cbf610197ff459964a87ccc51d13bcfc2ea970c1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich-theme-manager/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rich-theme-manager/default.nix b/pkgs/development/python-modules/rich-theme-manager/default.nix
index b296713afb19..72a587793d71 100644
--- a/pkgs/development/python-modules/rich-theme-manager/default.nix
+++ b/pkgs/development/python-modules/rich-theme-manager/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rich-theme-manager";
   version = "0.11.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "RhetTbull";
     repo = "rich_theme_manager";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nSNG+lWOPmh66I9EmPvWqbeceY/cu+zBpgVlDTNuHc0=";
   };
 
@@ -31,4 +31,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/RhetTbull/rich_theme_manager";
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
