From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/test-driver: read test script from store instead of env var
Date: Sun, 02 Aug 2026 00:20:50 +0000
Message-ID: <548270.patch.004d8397a9d8@nixpkgs.nixlore.dev>
In-Reply-To: <548270@nixpkgs.nixlore.dev>
References: <548270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548270/commits/004d8397a9d835acabb46686b0795cf5e4107cc4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The env var approach caps out at 128K which makes large test scripts fail checks with:
```
error: executing '.../bin/bash': Argument list too long
```

The script already exists in the store, let's use that.
---
 nixos/lib/testing/driver.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index c15578f4fbfc..31173219f88c 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -68,9 +68,11 @@ let
         ++ lib.optionals (!config.skipTypeCheck) [ hostPkgs.ty ]
         ++ lib.optionals (!config.skipLint) [ hostPkgs.ruff ];
         buildInputs = [ testDriver ];
-        testScript = config.testScriptString;
         preferLocalBuild = true;
-        passthru = config.passthru;
+        passthru = config.passthru // {
+          # testScript used to be a part of the derivation attributes, kept for backwards compat.
+          testScript = config.testScriptString;
+        };
         meta = config.meta // {
           mainProgram = "nixos-test-driver";
         };
@@ -82,7 +84,7 @@ let
           # prepend type hints so the test script can be type checked with ty
           cat "${../test-script-prepend.py}" >> testScriptWithTypes
           echo "${toString typeHints}" >> testScriptWithTypes
-          echo -n "$testScript" >> testScriptWithTypes
+          cat "${config.driverConfiguration.test_script}" >> testScriptWithTypes
         ''}
 
         ${lib.optionalString (!config.skipTypeCheck) ''
