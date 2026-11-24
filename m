From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] haskellPackages: echo {build,check,haddock}Flags
Date: Tue, 24 Nov 2026 13:25:04 +0000
Message-ID: <592570.patch.0d97a8591022@nixpkgs.nixlore.dev>
In-Reply-To: <592570@nixpkgs.nixlore.dev>
References: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570/commits/0d97a859102233b0659b0db7e0f5fcd2fb5c2c36
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, only the configure flags were echoed so far,
I think it is useful for debugging to echo all relevant flags.
In particular if people want to debug why their package doesn't build anymore
after the switch to structured attributes.
---
 pkgs/development/haskell-modules/generic-builder.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index be37cbe3c2db..b0a3ae0b1a57 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -875,6 +875,7 @@ lib.fix (
         local -a haskellBuildFlagsArray
         concatTo haskellBuildFlagsArray buildFlags
 
+        echo buildFlags: "''${haskellBuildFlagsArray[@]}"
         ${setupCommand} build ${buildTarget} "''${haskellBuildFlagsArray[@]}"
         runHook postBuild
       '';
@@ -903,6 +904,7 @@ lib.fix (
         concatTo haskellCheckFlagsArray checkFlags checkFlagsArray
 
         export NIX_GHC_PACKAGE_PATH_FOR_TEST="''${NIX_GHC_PACKAGE_PATH_FOR_TEST:-$packageConfDir:}"
+        echo checkFlags: "''${haskellCheckFlagsArray[@]}"
         ${setupCommand} test ${testTargetsString} "''${haskellCheckFlagsArray[@]}"
 
         runHook postCheck
@@ -915,6 +917,7 @@ lib.fix (
           local -a haddockFlagsArray
           concatTo haddockFlagsArray haddockFlags
 
+          echo haddockFlags: "''${haddockFlagsArray[@]}"
           ${setupCommand} haddock --html \
             ${optionalString doHoogle "--hoogle"} \
             ${optionalString doHaddockQuickjump "--quickjump"} \
