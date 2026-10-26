From: "Lovis Rentsch" <gpg@lovirent.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxpaint: fix tuxpaint-import shebang
Date: Mon, 26 Oct 2026 18:17:10 +0000
Message-ID: <579325.patch.5391b72917cb@nixpkgs.nixlore.dev>
In-Reply-To: <579325@nixpkgs.nixlore.dev>
References: <579325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579325/commits/5391b72917cb8992f35aeaf87a46155bf669c165
X-GitHub-Login: BaerLKR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxpaint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tu/tuxpaint/package.nix b/pkgs/by-name/tu/tuxpaint/package.nix
index 5e81c3583ef4..690b231e5f48 100644
--- a/pkgs/by-name/tu/tuxpaint/package.nix
+++ b/pkgs/by-name/tu/tuxpaint/package.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r $out/share/pixmaps
 
     # Requirements for tuxpaint-import
+    patchShebangs --build $out/bin/tuxpaint-import
     wrapProgram $out/bin/tuxpaint-import \
       --prefix PATH : ${lib.makeBinPath [ netpbm ]}
   '';
