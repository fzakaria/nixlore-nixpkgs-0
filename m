From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] encode-sans: use installFonts
Date: Sun, 26 Apr 2026 00:26:15 +0000
Message-ID: <513529.patch.766cd7ab2058@nixpkgs.nixlore.dev>
In-Reply-To: <513529@nixpkgs.nixlore.dev>
References: <513529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513529/commits/766cd7ab20584bb637dcbd487432ca6ca7b0236e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/encode-sans/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/en/encode-sans/package.nix b/pkgs/by-name/en/encode-sans/package.nix
index ef4e54045612..68a88f23f320 100644
--- a/pkgs/by-name/en/encode-sans/package.nix
+++ b/pkgs/by-name/en/encode-sans/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -13,13 +14,10 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-TPAUc5msAUgJZHibjgYaS2TOuzKFy0rje9ZQTXE6s+w=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -Dm644 *.ttf                 -t $out/share/fonts/truetype
+  postInstall = ''
     install -Dm644 README.md FONTLOG.txt -t $out/share/doc/${pname}-${version}
-
-    runHook postInstall
   '';
 
   meta = {
