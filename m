From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alsa-plugins: use finalAttrs pattern
Date: Thu, 24 Jul 2025 14:22:56 +0000
Message-ID: <428074.patch.ebab06c1ffe0@nixpkgs.nixlore.dev>
In-Reply-To: <428074@nixpkgs.nixlore.dev>
References: <428074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428074/commits/ebab06c1ffe045534d036ca401613864df4ccb26
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-plugins/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
index faf21f02f1e7..3dfba09e251d 100644
--- a/pkgs/by-name/al/alsa-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-plugins/package.nix
@@ -11,12 +11,12 @@
   speexdsp,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "alsa-plugins";
   version = "1.2.12";
 
   src = fetchurl {
-    url = "mirror://alsa/plugins/alsa-plugins-${version}.tar.bz2";
+    url = "mirror://alsa/plugins/alsa-plugins-${finalAttrs.version}.tar.bz2";
     hash = "sha256-e9ioPTBOji2GoliV2Nyw7wJFqN8y4nGVnNvcavObZvI=";
   };
 
@@ -38,4 +38,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.marcweber ];
     platforms = platforms.linux;
   };
-}
+})
