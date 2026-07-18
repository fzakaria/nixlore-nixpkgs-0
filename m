From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textnets: fix strict dependency pinning
Date: Sat, 18 Jul 2026 12:31:20 +0000
Message-ID: <543218.patch.3d84ca9f158a@nixpkgs.nixlore.dev>
In-Reply-To: <543218@nixpkgs.nixlore.dev>
References: <543218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543218/commits/3d84ca9f158aff970ab8aa5dbbf6ac2d16460365
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds failed due to pandas<3.0.0,>=2.2.3 not satisfied by version 3.0.4
---
 pkgs/development/python-modules/textnets/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
index 91b2a380b5f3..65e5d7e3dea4 100644
--- a/pkgs/development/python-modules/textnets/default.nix
+++ b/pkgs/development/python-modules/textnets/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "toolz"
+    "pandas"
   ];
 
   dependencies = [
