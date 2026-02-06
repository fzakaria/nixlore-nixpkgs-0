From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.testscenarios: disable tests
Date: Fri, 06 Feb 2026 16:12:49 +0000
Message-ID: <487673.patch.5698e8be8692@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/5698e8be86921f5c0953bfbb048ebaaadc54314c
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They stopped being compatible with testtools 2.8, the patch to fix does
not apply and the repo has no useful tags.
---
 pkgs/development/python-modules/testscenarios/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/testscenarios/default.nix b/pkgs/development/python-modules/testscenarios/default.nix
index 81c48bafe257..1daf777f6ede 100644
--- a/pkgs/development/python-modules/testscenarios/default.nix
+++ b/pkgs/development/python-modules/testscenarios/default.nix
@@ -40,6 +40,8 @@ buildPythonPackage rec {
     testtools
   ];
 
+  doCheck = false; # tests not compatible with teststools 2.8
+
   checkPhase = ''
     runHook preCheck
 
