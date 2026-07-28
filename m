From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: print invalid config with lines
Date: Tue, 28 Jul 2026 17:06:58 +0000
Message-ID: <546757.patch.a81b333b9312@nixpkgs.nixlore.dev>
In-Reply-To: <546757@nixpkgs.nixlore.dev>
References: <546757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546757/commits/a81b333b93126684fdb598be4aa682ea154447b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b95de29eda49925c3bb5c39702e68831e508c2e)
---
 nixos/modules/services/networking/bind.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 28b4a1b306bb..0f1e12058f09 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -89,7 +89,7 @@ let
       ${lib.optionalString cfg.checkConfig ''
         echo "Checking named configuration file...";
         mkdir -p ${testFakeDir}
-        ${lib.getExe' bindPkg "named-checkconf"} -z $target
+        ${lib.getExe' bindPkg "named-checkconf"} -z $target || { exit=$?; cat -n $target; exit $exit; }
       ''}
 
       substituteInPlace $target \
