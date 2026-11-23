From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gap: add pkgConfigModules/testMetaPkgConfig
Date: Mon, 23 Nov 2026 17:01:41 +0000
Message-ID: <592193.patch.d5bf8feb64a8@nixpkgs.nixlore.dev>
In-Reply-To: <592193@nixpkgs.nixlore.dev>
References: <592193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592193/commits/d5bf8feb64a84bcd3bc6f343efec703dbd8105c5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gap/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ga/gap/package.nix b/pkgs/by-name/ga/gap/package.nix
index dca40581b59a..5898426cc58b 100644
--- a/pkgs/by-name/ga/gap/package.nix
+++ b/pkgs/by-name/ga/gap/package.nix
@@ -8,6 +8,7 @@
   gmp,
   pari,
   zlib,
+  testers,
   # one of
   # - "minimal" (~400M):
   #     Install the bare minimum of packages required by gap to start.
@@ -151,6 +152,8 @@ stdenv.mkDerivation rec {
     rm -rf pkg
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Computational discrete algebra system";
     # We are also grateful to ChrisJefferson for previous work on the package,
@@ -164,5 +167,6 @@ stdenv.mkDerivation rec {
     hydraPlatforms = lib.optionals (!keepAllPackages) meta.platforms;
     license = lib.licenses.gpl2;
     homepage = "https://www.gap-system.org";
+    pkgConfigModules = [ "libgap" ];
   };
 }
