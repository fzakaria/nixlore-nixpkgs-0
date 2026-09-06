From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linearicons-free: use installFonts
Date: Sun, 06 Sep 2026 16:23:10 +0000
Message-ID: <560595.patch.53f8da721ce8@nixpkgs.nixlore.dev>
In-Reply-To: <560595@nixpkgs.nixlore.dev>
References: <560595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560595/commits/53f8da721ce800e2c9efc87ded4333fecde971a2
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linearicons-free/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/linearicons-free/package.nix b/pkgs/by-name/li/linearicons-free/package.nix
index 4df1923e3b63..e0afb5a08e0b 100644
--- a/pkgs/by-name/li/linearicons-free/package.nix
+++ b/pkgs/by-name/li/linearicons-free/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchzip,
   stdenvNoCC,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -13,13 +14,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-0Gb0CRdgzSnpeN+x8TrH5TCrAA57+jsBWZ4FgJ8cm08=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -D -m444 -t $out/share/fonts/truetype $src/Desktop\ Font/Linearicons-Free.ttf
-
-    runHook postInstall
-  '';
+  preInstall = ''cd "$src/Desktop Font/"'';
 
   meta = {
     description = "Crisp Line Icons by Perxis";
