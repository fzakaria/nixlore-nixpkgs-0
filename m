From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: print invalid config with lines
Date: Sun, 14 Jun 2026 20:39:19 +0000
Message-ID: <531782.patch.6b95de29eda4@nixpkgs.nixlore.dev>
In-Reply-To: <531782@nixpkgs.nixlore.dev>
References: <531782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531782/commits/6b95de29eda49925c3bb5c39702e68831e508c2e
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
