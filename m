From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.labgrid: switch to finalAttrs
Date: Thu, 11 Jun 2026 06:56:33 +0000
Message-ID: <530622.patch.3b1a7b3fd4b4@nixpkgs.nixlore.dev>
In-Reply-To: <530622@nixpkgs.nixlore.dev>
References: <530622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530622/commits/3b1a7b3fd4b4e6073beb1a767e79d9e17ac92283
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 608a014d38467a69c95dfc417430cd10a95017c3)
---
 pkgs/development/python-modules/labgrid/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index afeab08c5e3e..33dd0d3e0847 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -29,7 +29,7 @@
   xmodem,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "labgrid";
   version = "25.0.1";
   pyproject = true;
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "labgrid-project";
     repo = "labgrid";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-cLofkkp2T6Y9nQ5LIS7w9URZlt8DQNN8dm3NnrvcKWY=";
   };
 
@@ -121,4 +121,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ emantor ];
     platforms = with lib.platforms; linux;
   };
-}
+})
