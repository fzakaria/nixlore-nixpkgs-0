From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nipap-cli: remove explicit pythonImportsCheckHook
Date: Sat, 08 Aug 2026 22:53:27 +0000
Message-ID: <550629.patch.e197e431473a@nixpkgs.nixlore.dev>
In-Reply-To: <550629@nixpkgs.nixlore.dev>
References: <550629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550629/commits/e197e431473a19c658e2b371b0fb0af7cc76da36
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is automatically included by buildPythonApplication
and this caused the check to be executed twice.
---
 pkgs/by-name/ni/nipap-cli/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ni/nipap-cli/package.nix b/pkgs/by-name/ni/nipap-cli/package.nix
index 4c4cd4707857..822cac50dc05 100644
--- a/pkgs/by-name/ni/nipap-cli/package.nix
+++ b/pkgs/by-name/ni/nipap-cli/package.nix
@@ -29,9 +29,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pynipap
   ];
 
-  checkInputs = with python3Packages; [
-    pythonImportsCheckHook
-  ];
   pythonImportsCheck = [
     "nipap_cli.nipap_cli"
   ];
