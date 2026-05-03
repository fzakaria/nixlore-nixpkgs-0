From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dancing-script: use installFonts
Date: Sun, 03 May 2026 20:55:37 +0000
Message-ID: <516230.patch.a7a9e23c3633@nixpkgs.nixlore.dev>
In-Reply-To: <516230@nixpkgs.nixlore.dev>
References: <516230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516230/commits/a7a9e23c3633701df00c7da4dde3eb0463cbc9eb
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dancing-script/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/da/dancing-script/package.nix b/pkgs/by-name/da/dancing-script/package.nix
index fe1610a1b11a..adae86f52a25 100644
--- a/pkgs/by-name/da/dancing-script/package.nix
+++ b/pkgs/by-name/da/dancing-script/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -15,13 +16,9 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-B9oAZFPH3dG/Nt5FfKfFVJYtfUKGK0AXNkQHRC7IgdU=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -m444 -Dt $out/share/fonts/truetype fonts/ttf/*.ttf
-
-    runHook postInstall
-  '';
+  preInstall = "rm -r legacy";
 
   meta = {
     description = "Dancing Script";
