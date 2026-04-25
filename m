From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] myrica: use installFonts
Date: Sat, 25 Apr 2026 23:24:51 +0000
Message-ID: <513516.patch.6ac0efdd8f6e@nixpkgs.nixlore.dev>
In-Reply-To: <513516@nixpkgs.nixlore.dev>
References: <513516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513516/commits/6ac0efdd8f6e74ac3d9431b8518b989f5af3686f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myrica/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/my/myrica/package.nix b/pkgs/by-name/my/myrica/package.nix
index f49b6cc63291..f792cb8a5035 100644
--- a/pkgs/by-name/my/myrica/package.nix
+++ b/pkgs/by-name/my/myrica/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -16,14 +17,14 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-kx+adbN2DsO81KJFt+FGAPZN+1NpE9xiagKZ4KyaJV0=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    mkdir -p $out/share/fonts/truetype
-    cp product/*.TTC $out/share/fonts/truetype
+  # only collect font collections
 
-    runHook postInstall
-  '';
+  includeFonts = [
+    "Myrica"
+    "MyricaM"
+  ];
 
   meta = {
     homepage = "https://myrica.estable.jp/";
