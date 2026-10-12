From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.simplesqlite: relax typepy
Date: Mon, 12 Oct 2026 08:37:30 +0000
Message-ID: <573108.patch.883176d77fd8@nixpkgs.nixlore.dev>
In-Reply-To: <573108@nixpkgs.nixlore.dev>
References: <573108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573108/commits/883176d77fd88eebf7c6bd35c7ade78c656dd304
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow typepy 2.0.0 after fixing the same constraint in sqliteschema. The
existing pytest suite passes with this version (1682 passed,
11 skipped).
---
 pkgs/development/python-modules/simplesqlite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/simplesqlite/default.nix b/pkgs/development/python-modules/simplesqlite/default.nix
index 49a11e1a7b64..4f263441afc4 100644
--- a/pkgs/development/python-modules/simplesqlite/default.nix
+++ b/pkgs/development/python-modules/simplesqlite/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
     hash = "sha256-PObyZmmECxp6keRymYFGi4Uf07yNHu6rUIqSrRx2bPE=";
   };
 
+  pythonRelaxDeps = [ "typepy" ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
