From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.17.9 -> 0.19.0
Date: Sat, 10 Oct 2026 15:49:37 +0000
Message-ID: <572527.patch.eff307ec2dd2@nixpkgs.nixlore.dev>
In-Reply-To: <572527@nixpkgs.nixlore.dev>
References: <572527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572527/commits/eff307ec2dd24a50be82958d7077499b2da782e4
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index 86a87bb805ea..629eefe8daaf 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -16,10 +16,12 @@ let
     src = fetchFromGitHub {
       owner = "basicswap";
       repo = "secp256k1";
-      rev = "fd8b63ccf8bcb48358a42c456f34e2488a55a688";
-      hash = "sha256-/bmKZRBBjirI4YqRKfzoxdAt6UVoWHmrNQQHX7l+eH8=";
+      rev = "98679b41ab5f03bcc87a0849405de7dc34be04c4";
+      hash = "sha256-09sL1lNMCDM3OfV9oBLubfgUdomhNJ5/pNjeEMViJsI=";
     };
     configureFlags = old.configureFlags ++ [
+      "--enable-build-tests=no"
+      "--enable-build-exhaustive-tests=no"
       "--enable-experimental"
       "--enable-module-ed25519"
       "--enable-module-generator"
@@ -32,12 +34,12 @@ let
       secp256k1 = secp256k1_basicswap;
     }).overrideAttrs
       {
-        version = "21.0.3";
+        version = "21.0.4";
         src = fetchFromGitHub {
           owner = "basicswap";
           repo = "coincurve";
-          tag = "basicswap_v0.3";
-          hash = "sha256-lSEdwV7jhYa5ERHEVDuLA84JGGVsbvVoOqSRXU5AbCE=";
+          tag = "basicswap_v0.4";
+          hash = "sha256-Aq/Ni6clM/OtbDK0ALwOTOZBit2bWNzVLfzkBku+X1A=";
         };
         patches = [ ];
       };
@@ -54,14 +56,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "basicswap";
-  version = "0.17.9";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JJ+Q49PaxMMiQ9ORa5enK/lprIJkW9vyw+dRnaZHf6s=";
+    hash = "sha256-2k9Jcsgb1GyN8Sx8lDS9Ql15kVjIXx7LuEeLbzNcQKc=";
   };
 
   postPatch = ''
