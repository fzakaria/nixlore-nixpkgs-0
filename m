From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lsprotocol_2023: exclude from automatic updates
Date: Thu, 08 Jan 2026 15:37:32 +0000
Message-ID: <478108.patch.eb4c2e0b6a1a@nixpkgs.nixlore.dev>
In-Reply-To: <478108@nixpkgs.nixlore.dev>
References: <478108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478108/commits/eb4c2e0b6a1a4dfb9eeaa48bbed0ec45969f8844
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lsprotocol/2023.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lsprotocol/2023.nix b/pkgs/development/python-modules/lsprotocol/2023.nix
index 719014d3fa6d..2e9a97c58df7 100644
--- a/pkgs/development/python-modules/lsprotocol/2023.nix
+++ b/pkgs/development/python-modules/lsprotocol/2023.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "lsprotocol";
-  version = "2023.0.1";
+  version = "2023.0.1"; # nixpkgs-update: no auto update
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -57,6 +57,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "lsprotocol" ];
 
+  passthru.skipBulkUpdate = true;
+
   meta = {
     description = "Python implementation of the Language Server Protocol";
     homepage = "https://github.com/microsoft/lsprotocol";
