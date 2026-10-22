From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] source-code-pro: use installFontsHook
Date: Thu, 22 Oct 2026 19:16:56 +0000
Message-ID: <577497.patch.bcea6d83389c@nixpkgs.nixlore.dev>
In-Reply-To: <577497@nixpkgs.nixlore.dev>
References: <577497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577497/commits/bcea6d83389c7b2d15d9e584e3971820673973f4
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/source-code-pro/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/source-code-pro/package.nix b/pkgs/by-name/so/source-code-pro/package.nix
index 5bfc8aafd2a0..9e505598ae4a 100644
--- a/pkgs/by-name/so/source-code-pro/package.nix
+++ b/pkgs/by-name/so/source-code-pro/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,13 +15,9 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-+BnfmD+AjObSoVxPvFAqbnMD2j5qf2YmbXGQtXoaiy0=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 OTF/*.otf -t $out/share/fonts/opentype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [
+    installFonts
+  ];
 
   meta = {
     description = "Monospaced font family for user interface and coding environments";
