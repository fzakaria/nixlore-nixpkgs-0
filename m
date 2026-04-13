From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos-test-driver: don't make warnings in the linter errors at this point
Date: Mon, 13 Apr 2026 16:18:23 +0000
Message-ID: <509615.patch.5b78f8515484@nixpkgs.nixlore.dev>
In-Reply-To: <509615@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615/commits/5b78f8515484cbd2a43b2a122b03c749f04c72ec
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/driver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 7421c25b2fbd..69392eb052af 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -85,7 +85,7 @@ let
           echo "Running type check (enable/disable: config.skipTypeCheck)"
           echo "See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck"
 
-          ty check --error-on-warning testScriptWithTypes
+          ty check testScriptWithTypes
         ''}
 
         ${lib.optionalString (!config.skipLint) ''
