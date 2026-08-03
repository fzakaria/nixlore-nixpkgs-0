From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orbitron: use installFonts
Date: Mon, 03 Aug 2026 01:25:46 +0000
Message-ID: <548634.patch.346642c70187@nixpkgs.nixlore.dev>
In-Reply-To: <548634@nixpkgs.nixlore.dev>
References: <548634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548634/commits/346642c70187b92a2cbd7d4f38640c3eedb7809a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbitron/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/or/orbitron/package.nix b/pkgs/by-name/or/orbitron/package.nix
index 944cb98bff98..b139b2b306cb 100644
--- a/pkgs/by-name/or/orbitron/package.nix
+++ b/pkgs/by-name/or/orbitron/package.nix
@@ -2,12 +2,18 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "orbitron";
   version = "2011-05-25";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "theleagueof";
     repo = "orbitron";
@@ -15,14 +21,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-zjNPVrDUxcQbrsg1/8fFa6Wenu1yuG/XDfKA7NVZ0rA=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m444 -t $out/share/fonts/truetype $src/*.ttf
-    install -D -m444 -t $out/share/fonts/opentype $src/*.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://www.theleagueofmoveabletype.com/orbitron";
