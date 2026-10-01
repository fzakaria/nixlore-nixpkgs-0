From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazarus: fix build
Date: Thu, 01 Oct 2026 05:57:36 +0000
Message-ID: <568901.patch.d02c4b3f3dbc@nixpkgs.nixlore.dev>
In-Reply-To: <568901@nixpkgs.nixlore.dev>
References: <568901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568901/commits/d02c4b3f3dbc632ac2b26f4e7b99f2e152b5018a
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fpc/lazarus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index f2f285a96c78..6b13bd280e21 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -131,7 +131,7 @@ stdenv.mkDerivation rec {
 
   postInstall =
     let
-      ldFlags = ''$(echo "$NIX_LDFLAGS" | sed -re 's/-rpath [^ ]+//g')'';
+      ldFlags = ''$(echo "$NIX_LDFLAGS" | sed -re 's/-rpath [^ ]+//g' | sed -re 's/(^ *| *$)//g;')'';
     in
     ''
       wrapProgram $out/bin/startlazarus \
