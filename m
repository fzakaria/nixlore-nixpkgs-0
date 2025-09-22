From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcache-tools: fix cross compilation
Date: Mon, 22 Sep 2025 18:24:42 +0000
Message-ID: <445296.patch.283fb9494006@nixpkgs.nixlore.dev>
In-Reply-To: <445296@nixpkgs.nixlore.dev>
References: <445296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445296/commits/283fb9494006da63750cb5ee46816cdd44c141ff
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcache-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bc/bcache-tools/package.nix b/pkgs/by-name/bc/bcache-tools/package.nix
index 0b20b7d00475..9220ff281f25 100644
--- a/pkgs/by-name/bc/bcache-tools/package.nix
+++ b/pkgs/by-name/bc/bcache-tools/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
         -e "/INSTALL.*initcpio\/install/d" \
         -e "/INSTALL.*dracut\/module-setup.sh/d" \
         -e "/INSTALL.*probe-bcache/d" \
+        -e "s/pkg-config/$PKG_CONFIG/" \
         -i Makefile
     # * Remove probe-bcache which is handled by util-linux
     sed -e "/probe-bcache/d" \
