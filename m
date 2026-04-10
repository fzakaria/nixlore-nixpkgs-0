From: "Edward" <9159652+winterec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] edukai: use installFonts hook
Date: Fri, 10 Apr 2026 07:00:20 +0000
Message-ID: <508543.patch.9da7ef54e488@nixpkgs.nixlore.dev>
In-Reply-To: <508543@nixpkgs.nixlore.dev>
References: <508543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508543/commits/9da7ef54e488dbccf985e27db30b8c44d63474f6
X-GitHub-Login: winterec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edukai/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ed/edukai/package.nix b/pkgs/by-name/ed/edukai/package.nix
index 4a697e5b1ad5..371f3f4d4970 100644
--- a/pkgs/by-name/ed/edukai/package.nix
+++ b/pkgs/by-name/ed/edukai/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   lib,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -13,10 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sha256 = "sha256-B4TwTPX1dsq6rB4YunY6q2yx2OJhNhmn3an/dJwDPJc=";
   };
 
-  installPhase = ''
-    mkdir -p $out/share/fonts/
-    mv *.ttf $out/share/fonts/
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "MOE Standard Kai Font, a Chinese font by the Ministry of Education, ROC (Taiwan)";
