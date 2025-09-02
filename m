From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tpm-tools: use finalAttrs
Date: Tue, 02 Sep 2025 04:51:01 +0000
Message-ID: <439418.patch.ba74bf68a25b@nixpkgs.nixlore.dev>
In-Reply-To: <439418@nixpkgs.nixlore.dev>
References: <439418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439418/commits/ba74bf68a25be83cd265a3de3ae7147568b5d1df
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tp/tpm-tools/package.nix b/pkgs/by-name/tp/tpm-tools/package.nix
index 062e2258a313..d6ee0a09135d 100644
--- a/pkgs/by-name/tp/tpm-tools/package.nix
+++ b/pkgs/by-name/tp/tpm-tools/package.nix
@@ -9,12 +9,12 @@
   perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tpm-tools";
   version = "1.3.9.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/trousers/tpm-tools/${version}/tpm-tools-${version}.tar.gz";
+    url = "mirror://sourceforge/trousers/tpm-tools/${finalAttrs.version}/tpm-tools-${finalAttrs.version}.tar.gz";
     hash = "sha256-ivg3lJouwwsZU4msiisxvEn+MVBQdRt9TQ1DK/eBKpc=";
   };
 
@@ -49,4 +49,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.ak ];
     platforms = platforms.unix;
   };
-}
+})
