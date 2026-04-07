From: "Twig" <git@beaver.mom>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.davey: clean up review changes
Date: Tue, 07 Apr 2026 16:17:08 +0000
Message-ID: <507646.patch.3d0a7278d5a3@nixpkgs.nixlore.dev>
In-Reply-To: <507646@nixpkgs.nixlore.dev>
References: <507646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507646/commits/3d0a7278d5a383662bdceed6942422e7f7f94453
X-GitHub-Login: JustTemmie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/davey/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/davey/default.nix b/pkgs/development/python-modules/davey/default.nix
index 392d562320f8..f940bc0384eb 100644
--- a/pkgs/development/python-modules/davey/default.nix
+++ b/pkgs/development/python-modules/davey/default.nix
@@ -6,20 +6,19 @@
   maturin,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "davey";
   version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "Snazzah";
     repo = "davey";
-    tag = "py-${version}";
+    tag = "py-${finalAttrs.version}";
     hash = "sha256-WR8OBYZXNxFfToVn0ZNkacZPN04w/y3tCK6/xCP50gI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    name = "${pname}-${version}";
+    inherit (finalAttrs) pname version src;
     hash = "sha256-kLLOuwGCfkByXt6LW8vGxS1JYQW+r/tW7dOiKx6M4k4=";
   };
 
@@ -39,9 +38,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "davey" ];
 
   meta = {
-    description = "A Discord Audio & Video End-to-End Encryption (DAVE) Protocol Rust implementation";
+    description = "Discord Audio & Video End-to-End Encryption (DAVE) Protocol Rust implementation";
     homepage = "https://github.com/Snazzah/davey";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ twig ];
   };
-}
+})
