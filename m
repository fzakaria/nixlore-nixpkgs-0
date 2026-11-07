From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coin-utils: specify and test meta.pkgConfigModules
Date: Sat, 07 Nov 2026 16:50:57 +0000
Message-ID: <584571.patch.e7a3a676bebd@nixpkgs.nixlore.dev>
In-Reply-To: <584571@nixpkgs.nixlore.dev>
References: <584571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584571/commits/e7a3a676bebd643664131e1077a00b13fb999aa0
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coin-utils/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/coin-utils/package.nix b/pkgs/by-name/co/coin-utils/package.nix
index ef8307ef846a..3438cadc575d 100644
--- a/pkgs/by-name/co/coin-utils/package.nix
+++ b/pkgs/by-name/co/coin-utils/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,10 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     license = lib.licenses.epl20;
     homepage = "https://github.com/coin-or/CoinUtils";
     description = "Collection of classes and helper functions that are generally useful to multiple COIN-OR projects";
     maintainers = with lib.maintainers; [ tmarkus ];
+    pkgConfigModules = [ "coinutils" ];
   };
 })
