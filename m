From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] elasticsearch7: refactor derivation
Date: Sun, 22 Mar 2026 14:16:04 +0000
Message-ID: <502221.patch.4a9c088600a3@nixpkgs.nixlore.dev>
In-Reply-To: <502221@nixpkgs.nixlore.dev>
References: <502221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502221/commits/4a9c088600a327a2805d820fc2b470f73f4e2b68
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elasticsearch7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/elasticsearch7/package.nix b/pkgs/by-name/el/elasticsearch7/package.nix
index 3cf259916fad..aa32fadec793 100644
--- a/pkgs/by-name/el/elasticsearch7/package.nix
+++ b/pkgs/by-name/el/elasticsearch7/package.nix
@@ -24,12 +24,12 @@ let
   };
   util-linux = util-linuxMinimal;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "elasticsearch";
   version = elk7Version;
 
   src = fetchurl {
-    url = "https://artifacts.elastic.co/downloads/elasticsearch/${pname}-${version}-${plat}-${arch}.tar.gz";
+    url = "https://artifacts.elastic.co/downloads/elasticsearch/elasticsearch-${finalAttrs.version}-${plat}-${arch}.tar.gz";
     hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
   };
 
@@ -96,4 +96,4 @@ stdenv.mkDerivation rec {
       basvandijk
     ];
   };
-}
+})
