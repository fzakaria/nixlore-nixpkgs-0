From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixosTests.php.pcre: fix eval
Date: Wed, 21 Oct 2026 14:00:03 +0000
Message-ID: <576853.patch.ac21430f558e@nixpkgs.nixlore.dev>
In-Reply-To: <576853@nixpkgs.nixlore.dev>
References: <576853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576853/commits/ac21430f558e5714364c7e4757b8b680815bb538
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/php/pcre.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/php/pcre.nix b/nixos/tests/php/pcre.nix
index fb4c59e310da..e74f44961577 100644
--- a/nixos/tests/php/pcre.nix
+++ b/nixos/tests/php/pcre.nix
@@ -20,7 +20,7 @@ in
         adminAddr = "please@dont.contact";
         phpPackage = php;
         enablePHP = true;
-        phpOptions = "pcre.jit = true";
+        phpOptions."pcre.jit" = true;
         extraConfig =
           let
             testRoot = pkgs.writeText "index.php" ''
