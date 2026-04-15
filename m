From: "Alice Liddell" <rinslolss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update package.nix
Date: Wed, 15 Apr 2026 16:44:58 +0000
Message-ID: <510352.patch.1a2a5878249e@nixpkgs.nixlore.dev>
In-Reply-To: <510352@nixpkgs.nixlore.dev>
References: <510352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510352/commits/1a2a5878249e62135d7c6e71db07e036abe107df
X-GitHub-Login: petalmaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetch-3d/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fe/fetch-3d/package.nix b/pkgs/by-name/fe/fetch-3d/package.nix
index 0dc889d31fa8..81dd9bfc2d10 100644
--- a/pkgs/by-name/fe/fetch-3d/package.nix
+++ b/pkgs/by-name/fe/fetch-3d/package.nix
@@ -2,7 +2,6 @@
 , stdenv
 , fetchFromGitHub
 , makeWrapper
-, fastfetch
 }:
 
 stdenv.mkDerivation rec {
@@ -13,20 +12,16 @@ stdenv.mkDerivation rec {
     owner = "areofyl";
     repo = "fetch";
     rev = "master";
-    hash = "sha256-ybqmVtCAtP0Pg8ZmrW/boVUMnTfe4o+D9eAy/unqZ1w=";
+    sha256 = "08ky9k6l6pd5di0caj3a3naz2bafpjf4rqyvh0bnl6czww6632p4";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [ fastfetch ];
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
     make install PREFIX=$out
-    
-    wrapProgram $out/bin/fetch \
-      --prefix PATH : ${lib.makeBinPath [ fastfetch ]}
+
     runHook postInstall
   '';
 
@@ -38,4 +33,4 @@ stdenv.mkDerivation rec {
     mainProgram = "fetch";
     maintainers = with maintainers; [ red-hood-woods ]; 
   };
-}
\ No newline at end of file
+}
