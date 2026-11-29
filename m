From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: enable structuredAttrs and strictDeps
Date: Sun, 29 Nov 2026 23:17:18 +0000
Message-ID: <595286.patch.922d1d3a34c7@nixpkgs.nixlore.dev>
In-Reply-To: <595286@nixpkgs.nixlore.dev>
References: <595286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595286/commits/922d1d3a34c7283e84009c6527142589dfaddd82
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index c36db95b9a25..04b7b172b8e4 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -17,6 +17,7 @@ let
       hash = "sha256-co1ntvRwcyARLK3Jh2GonME+fDE+mzZnYKnVnDMm9qs=";
     };
     vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
+    __structuredAttrs = true;
     meta = {
       description = "Community managed domain list";
       homepage = "https://github.com/v2fly/domain-list-community";
@@ -32,6 +33,8 @@ stdenv.mkDerivation {
     src
     meta
     ;
+  __structuredAttrs = true;
+  strictDeps = true;
   buildPhase = ''
     runHook preBuild
     ${generator}/bin/domain-list-community -datapath $src/data
