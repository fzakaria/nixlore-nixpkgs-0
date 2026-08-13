From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/34] apngasm_2: use finalAttrs
Date: Thu, 13 Aug 2026 20:20:16 +0000
Message-ID: <552408.patch.6560c452a4a3@nixpkgs.nixlore.dev>
In-Reply-To: <552408@nixpkgs.nixlore.dev>
References: <552408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552408/commits/6560c452a4a3ab560ac4ccb98539702722b98e8b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apngasm_2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apngasm_2/package.nix b/pkgs/by-name/ap/apngasm_2/package.nix
index 1699357fc5b0..684360614a50 100644
--- a/pkgs/by-name/ap/apngasm_2/package.nix
+++ b/pkgs/by-name/ap/apngasm_2/package.nix
@@ -7,12 +7,12 @@
   zopfli,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "apngasm";
   version = "2.91";
 
   src = fetchzip {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}-src.zip";
+    url = "mirror://sourceforge/apngasm/apngasm-${finalAttrs.version}-src.zip";
     stripRoot = false;
     sha256 = "0qhljqql159xkn1l83vz0q8wvzr7rjz4jnhiy0zn36pgvacg0zn1";
   };
@@ -46,4 +46,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
   };
 
-}
+})
