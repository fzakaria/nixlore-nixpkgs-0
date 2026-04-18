From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ricty: use `google-fonts.inconsolata` subpackage
Date: Sat, 18 Apr 2026 10:27:21 +0000
Message-ID: <511127.patch.4500bda7bf4a@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127/commits/4500bda7bf4a80e66ffb6a8be55d915b2428436e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`google-fonts` has been split into individual font packages under the
`google-fonts` namespace.
---
 pkgs/by-name/ri/ricty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ricty/package.nix b/pkgs/by-name/ri/ricty/package.nix
index 92e68970b69c..9bc478545fcf 100644
--- a/pkgs/by-name/ri/ricty/package.nix
+++ b/pkgs/by-name/ri/ricty/package.nix
@@ -26,14 +26,14 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
-    google-fonts
+    google-fonts.inconsolata
     migu
     fontforge
     which
   ];
 
   buildPhase = ''
-    inconsolata=${google-fonts} migu=${migu} ./ricty_generator.sh auto
+    inconsolata=${google-fonts.inconsolata} migu=${migu} ./ricty_generator.sh auto
   '';
 
   installPhase = ''
