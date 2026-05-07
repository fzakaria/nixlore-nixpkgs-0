From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oswald: use installFonts
Date: Thu, 07 May 2026 06:05:59 +0000
Message-ID: <517552.patch.8452a6883911@nixpkgs.nixlore.dev>
In-Reply-To: <517552@nixpkgs.nixlore.dev>
References: <517552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517552/commits/8452a6883911fbe652fe614fcd38abc7885fb102
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oswald/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/os/oswald/package.nix b/pkgs/by-name/os/oswald/package.nix
index c842e8565ea4..a59bc0978cb4 100644
--- a/pkgs/by-name/os/oswald/package.nix
+++ b/pkgs/by-name/os/oswald/package.nix
@@ -2,12 +2,18 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "oswald";
   version = "4.103";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "OswaldFont";
@@ -15,12 +21,12 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-yoUduWHuuKDQaJnQ+CgeMw1vp2lgn/OVPokSDzEU7yk=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -Dm444 fonts/ttf/*.ttf -t $out/share/fonts/truetype
-    install -Dm444 fonts/variable/*.ttf -t $out/share/fonts/variable
+  preInstall = "rm -r legacy/";
 
+  installPhase = ''
+    runHook preInstall
     runHook postInstall
   '';
 
