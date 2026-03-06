From: "secufoe" <135814375+secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlxbf-bootimages: 4.11.0-13611 -> 4.14.0-13878
Date: Fri, 06 Mar 2026 14:10:30 +0000
Message-ID: <497233.patch.ab08aeb27e32@nixpkgs.nixlore.dev>
In-Reply-To: <497233@nixpkgs.nixlore.dev>
References: <497233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497233/commits/ab08aeb27e3223d530271410e93b634f252df41a
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlxbf-bootimages/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ml/mlxbf-bootimages/package.nix b/pkgs/by-name/ml/mlxbf-bootimages/package.nix
index 4c4c5203c12d..089eead9677e 100644
--- a/pkgs/by-name/ml/mlxbf-bootimages/package.nix
+++ b/pkgs/by-name/ml/mlxbf-bootimages/package.nix
@@ -5,13 +5,13 @@
   dpkg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mlxbf-bootimages";
-  version = "4.11.0-13611";
+  version = "4.14.0-13878";
 
   src = fetchurl {
-    url = "https://linux.mellanox.com/public/repo/bluefield/${version}/bootimages/prod/${pname}-signed_${version}_arm64.deb";
-    hash = "sha256-bZpZ6qnC3Q/BuOngS4ZoU6vjeekPjVom0KdDoJF5iko=";
+    url = "https://linux.mellanox.com/public/repo/doca/3.3.0-${finalAttrs.version}/ubuntu24.04/arm64/mlxbf-bootimages-signed_${finalAttrs.version}_arm64.deb";
+    hash = "sha256-CeUjmyU1kfsQWNFm/EN3arF7t8lM1o7p9oF7DqeiCnk=";
   };
 
   nativeBuildInputs = [
@@ -40,4 +40,4 @@ stdenv.mkDerivation rec {
       thillux
     ];
   };
-}
+})
