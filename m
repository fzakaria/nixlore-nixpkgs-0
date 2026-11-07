From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] versatiles: 5.4.0 -> 5.7.0
Date: Sat, 07 Nov 2026 22:48:16 +0000
Message-ID: <584731.patch.8edd2b48ecc1@nixpkgs.nixlore.dev>
In-Reply-To: <584731@nixpkgs.nixlore.dev>
References: <584731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584731/commits/8edd2b48ecc1cb03cedce6eaefb6a1287adf6b19
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versatiles/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index beacf6f55d71..f2cc2d55e706 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -14,16 +14,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "versatiles";
-  version = "5.4.0";
+  version = "5.7.0";
 
   src = fetchFromGitHub {
     owner = "versatiles-org";
     repo = "versatiles-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4PgwyLIQteBgt2PAG1Aav5CZxtTHc2Y/qM95cWd9YvA=";
+    hash = "sha256-DycA1qDcFvJHgw35NWrS6b/RSToxShf4RjQoF/pv+cQ=";
   };
 
-  cargoHash = "sha256-VsinNDQguSnJVO7NkaKQiXFhSVX4qenuP8gv5rlQ4GY=";
+  cargoHash =
+    if stdenv.hostPlatform.isDarwin then
+      "sha256-NyK2UcROa2GaFLVfZuNkwtjOuiXpjNvmA/7sUidTVAA="
+    else
+      "sha256-rcJIyU9GhUi/T2c6UkwCBurLRFare4miGZAunmBnffQ=";
 
   nativeBuildInputs = [
     pkg-config
