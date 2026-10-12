From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.sqliteschema: relax typepy
Date: Mon, 12 Oct 2026 08:37:29 +0000
Message-ID: <573108.patch.508cad3b0bc7@nixpkgs.nixlore.dev>
In-Reply-To: <573108@nixpkgs.nixlore.dev>
References: <573108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573108/commits/508cad3b0bc7ec19922ca08aeacb176cea3cdfc2
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow typepy 2.0.0, which is now used on staging. The existing passthru
pytest suite passes with this version (20 passed, 2 skipped).
---
 pkgs/development/python-modules/sqliteschema/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sqliteschema/default.nix b/pkgs/development/python-modules/sqliteschema/default.nix
index aa985a8fe238..64d9b54dd6fe 100644
--- a/pkgs/development/python-modules/sqliteschema/default.nix
+++ b/pkgs/development/python-modules/sqliteschema/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
     hash = "sha256-ZGDzGfj78v8o0GvAHcP26JiJCOWPaIr2h1Lqzh5AuSg=";
   };
 
+  pythonRelaxDeps = [ "typepy" ];
+
   nativeBuildInputs = [
     setuptools
     setuptools-scm
