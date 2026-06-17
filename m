From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.pyequihash: don't check metadata
Date: Wed, 17 Jun 2026 20:52:19 +0000
Message-ID: <532778.patch.0763df0110d4@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/0763df0110d4bd8fece56b1757ec72874b756ead
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyequihash/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyequihash/default.nix b/pkgs/development/python-modules/pyequihash/default.nix
index 54b033d2b89e..18d8e4a38e3f 100644
--- a/pkgs/development/python-modules/pyequihash/default.nix
+++ b/pkgs/development/python-modules/pyequihash/default.nix
@@ -31,6 +31,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "equihash" ];
 
+  # The Python bindings' version isn't updated in tandem with equihash
+  dontCheckPythonMetadata = true;
+
   checkPhase = ''
     runHook preCheck
 
