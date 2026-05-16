From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlc: 3.9a -> 3.12
Date: Sat, 16 May 2026 16:37:22 +0000
Message-ID: <521009.patch.8398de6d5189@nixpkgs.nixlore.dev>
In-Reply-To: <521009@nixpkgs.nixlore.dev>
References: <521009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521009/commits/8398de6d51893a3fc7c6a0d62bf31d3ff536f120
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlc/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ml/mlc/package.nix b/pkgs/by-name/ml/mlc/package.nix
index c6b8a3852dc2..6a2bad9d7450 100644
--- a/pkgs/by-name/ml/mlc/package.nix
+++ b/pkgs/by-name/ml/mlc/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
   patchelf,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mlc";
-  version = "3.9a";
+  version = "3.12";
 
   src = fetchurl {
-    url = "https://downloadmirror.intel.com/736634/mlc_v${version}.tgz";
-    sha256 = "EDa5V56qCPQxgCu4eddYiWDrk7vkYS0jisnG004L+jQ=";
+    url = "https://downloadmirror.intel.com/866182/mlc_v${finalAttrs.version}.tgz";
+    hash = "sha256-S492hdcZmN1dRFQyq0DCEVFYRiv801kROuVRqE4lDFA=";
   };
 
   sourceRoot = "Linux";
@@ -34,4 +34,4 @@ stdenv.mkDerivation rec {
     platforms = with lib.platforms; linux;
     mainProgram = "mlc";
   };
-}
+})
