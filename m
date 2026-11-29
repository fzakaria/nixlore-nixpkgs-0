From: "SaltedFishes" <main@saltedfishes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clash-nyanpasu: make bundled cores optional
Date: Sun, 29 Nov 2026 12:15:38 +0000
Message-ID: <595008.patch.3aec72cab6dc@nixpkgs.nixlore.dev>
In-Reply-To: <595008@nixpkgs.nixlore.dev>
References: <595008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595008/commits/3aec72cab6dc558f59d30162e81ef66cf980d72b
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129121538.sWd4rgP0KFCsi9eVChHU9W0hpIjZnU5nIy6bbYbsU94@z>

---
 pkgs/by-name/cl/clash-nyanpasu/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cl/clash-nyanpasu/package.nix b/pkgs/by-name/cl/clash-nyanpasu/package.nix
index 10741fe86ce9..159dbccc8719 100644
--- a/pkgs/by-name/cl/clash-nyanpasu/package.nix
+++ b/pkgs/by-name/cl/clash-nyanpasu/package.nix
@@ -31,6 +31,9 @@
   dbip-country-lite,
   v2ray-geoip,
   v2ray-domain-list-community,
+
+  withMihomo ? true,
+  withClashRs ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-nyanpasu";
@@ -168,8 +171,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # Add the binary files required at runtime to replace the include binary files previously prohibited in preBuild
     ln -s ${lib.getExe finalAttrs.passthru.nyanpasu-service} "$out/bin/nyanpasu-service"
+  ''
+  + lib.optionalString withMihomo ''
     ln -s ${mihomo}/bin/mihomo $out/bin/mihomo
+  ''
+  + lib.optionalString withClashRs ''
     ln -s ${clash-rs}/bin/clash-rs $out/bin/clash-rs
+  ''
+  + ''
     mkdir -p $out/lib/Clash\ Nyanpasu/resources
     ln -s ${dbip-country-lite.mmdb} $out/lib/Clash\ Nyanpasu/resources/Country.mmdb
     ln -s ${v2ray-geoip}/share/v2ray/geoip.dat $out/lib/Clash\ Nyanpasu/resources/geoip.dat
