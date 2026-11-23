From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gap: use finalAttrs
Date: Mon, 23 Nov 2026 17:01:43 +0000
Message-ID: <592193.patch.4a9122041096@nixpkgs.nixlore.dev>
In-Reply-To: <592193@nixpkgs.nixlore.dev>
References: <592193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592193/commits/4a91220410965be798b6f2a3f227083961a242da
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gap/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ga/gap/package.nix b/pkgs/by-name/ga/gap/package.nix
index 32b17dc93f0f..43d3163bb422 100644
--- a/pkgs/by-name/ga/gap/package.nix
+++ b/pkgs/by-name/ga/gap/package.nix
@@ -70,13 +70,13 @@ let
       -exec rm -r '{}' \;
     '';
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gap";
   # https://www.gap-system.org/Releases/
   version = "4.15.1";
 
   src = fetchurl {
-    url = "https://github.com/gap-system/gap/releases/download/v${version}/gap-${version}.tar.gz";
+    url = "https://github.com/gap-system/gap/releases/download/v${finalAttrs.version}/gap-${finalAttrs.version}.tar.gz";
     hash = "sha256-YEnVPpmxLiXC2EjbIaxKBjgKRv5MQVckPVVv4GkwBCw=";
   };
 
@@ -166,9 +166,9 @@ stdenv.mkDerivation rec {
     # keeping all packages increases the package size considerably, which is
     # why a local build is preferable in that situation. The timeframe is
     # reasonable and that way the binary cache doesn't get overloaded.
-    hydraPlatforms = lib.optionals (!keepAllPackages) meta.platforms;
+    hydraPlatforms = lib.optionals (!keepAllPackages) finalAttrs.meta.platforms;
     license = lib.licenses.gpl2;
     homepage = "https://www.gap-system.org";
     pkgConfigModules = [ "libgap" ];
   };
-}
+})
