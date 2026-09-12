From: "onelocked" <180497738+onelocked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hanazono: use installFonts
Date: Sat, 12 Sep 2026 23:15:18 +0000
Message-ID: <562714.patch.746fa4616cdc@nixpkgs.nixlore.dev>
In-Reply-To: <562714@nixpkgs.nixlore.dev>
References: <562714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562714/commits/746fa4616cdc263fd0aaa517d4019fea73bb5178
X-GitHub-Login: onelocked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hanazono/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hanazono/package.nix b/pkgs/by-name/ha/hanazono/package.nix
index f571f23fb778..3afed4dbb3a2 100644
--- a/pkgs/by-name/ha/hanazono/package.nix
+++ b/pkgs/by-name/ha/hanazono/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,10 +15,11 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-qd0q4wQnHBGLT7C+UQIiOHnxCnRCscMZcj3P5RRxD1U=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
     install -Dm644 *.txt -t $out/share/doc/hanazono
 
     runHook postInstall
