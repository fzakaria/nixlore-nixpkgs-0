From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.openusd: omit openshadinglanguage when withOsl=false
Date: Sat, 08 Nov 2025 15:33:27 +0000
Message-ID: <459786.patch.ccb19a887b7b@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786/commits/ccb19a887b7b52e087a425083e4655a8824a66d6
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openusd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index f7021bb56f1c..f38cc9c48a4f 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -79,7 +79,7 @@ buildPythonPackage rec {
     })
   ];
 
-  env.OSL_LOCATION = "${openshadinglanguage}";
+  env.OSL_LOCATION = lib.optionalString withOsl "${openshadinglanguage}";
 
   cmakeFlags = [
     "-DPXR_BUILD_ALEMBIC_PLUGIN=ON"
