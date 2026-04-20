From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wpa_supplicant: modernize derivation
Date: Mon, 20 Apr 2026 17:57:44 +0000
Message-ID: <511813.patch.658641976abb@nixpkgs.nixlore.dev>
In-Reply-To: <511813@nixpkgs.nixlore.dev>
References: <511813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511813/commits/658641976abbc562c5afd7b68402c315ad7bf018
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpa_supplicant/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wp/wpa_supplicant/package.nix b/pkgs/by-name/wp/wpa_supplicant/package.nix
index 64c3e9c0bf75..7fe7be234199 100644
--- a/pkgs/by-name/wp/wpa_supplicant/package.nix
+++ b/pkgs/by-name/wp/wpa_supplicant/package.nix
@@ -17,14 +17,14 @@
   unprivileged ? true,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "2.11";
 
   pname = "wpa_supplicant";
 
   src = fetchurl {
-    url = "https://w1.fi/releases/${pname}-${version}.tar.gz";
-    sha256 = "sha256-kS6gb3TjCo42+7aAZNbN/yGNjVkdsPxddd7myBrH/Ao=";
+    url = "https://w1.fi/releases/wpa_supplicant-${finalAttrs.version}.tar.gz";
+    hash = "sha256-kS6gb3TjCo42+7aAZNbN/yGNjVkdsPxddd7myBrH/Ao=";
   };
 
   patches = [
@@ -178,6 +178,6 @@ stdenv.mkDerivation rec {
     maintainers = [
     ];
     platforms = lib.platforms.linux;
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "w1.fi" version;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "w1.fi" finalAttrs.version;
   };
-}
+})
