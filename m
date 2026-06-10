From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.labgrid: switch to finalAttrs
Date: Wed, 10 Jun 2026 13:21:29 +0000
Message-ID: <530356.patch.608a014d3846@nixpkgs.nixlore.dev>
In-Reply-To: <530356@nixpkgs.nixlore.dev>
References: <530356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530356/commits/608a014d38467a69c95dfc417430cd10a95017c3
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labgrid/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index de7cd3d1fc33..e3ddb1fbca8b 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -30,7 +30,7 @@
   xmodem,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "labgrid";
   version = "25.0.1";
   pyproject = true;
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "labgrid-project";
     repo = "labgrid";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-cLofkkp2T6Y9nQ5LIS7w9URZlt8DQNN8dm3NnrvcKWY=";
   };
 
@@ -123,4 +123,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ emantor ];
     platforms = with lib.platforms; linux;
   };
-}
+})
