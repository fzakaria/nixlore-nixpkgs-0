From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xgboost: avoid R build dependency when unused
Date: Tue, 10 Feb 2026 07:12:03 +0000
Message-ID: <488972.patch.ee11d8403e25@nixpkgs.nixlore.dev>
In-Reply-To: <488972@nixpkgs.nixlore.dev>
References: <488972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488972/commits/ee11d8403e252bedbbf21b76eb27c4de1287469c
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgboost/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index 134da018efd4..cff46786a729 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -105,7 +105,7 @@ effectiveStdenv.mkDerivation rec {
 
   env = {
     # on Darwin, cmake uses find_library to locate R instead of using the PATH
-    NIX_LDFLAGS = "-L${R}/lib/R/lib";
+    NIX_LDFLAGS = lib.optionalString rLibrary "-L${R}/lib/R/lib";
 
     # Disable finicky tests from dmlc core that fail in Hydra. XGboost team
     # confirmed xgboost itself does not use this part of the dmlc code.
