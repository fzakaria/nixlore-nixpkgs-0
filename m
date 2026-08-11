From: "RYO" <harukz@outlook.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dm-mono: use installFonts
Date: Tue, 11 Aug 2026 14:25:50 +0000
Message-ID: <551511.patch.d58d9e172e04@nixpkgs.nixlore.dev>
In-Reply-To: <551511@nixpkgs.nixlore.dev>
References: <551511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551511/commits/d58d9e172e046c217a4ea661e07ee98e197b6099
X-GitHub-Login: harukz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dm-mono/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dm/dm-mono/package.nix b/pkgs/by-name/dm/dm-mono/package.nix
index a3f323aa6efb..ca36db7c66e0 100644
--- a/pkgs/by-name/dm/dm-mono/package.nix
+++ b/pkgs/by-name/dm/dm-mono/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 stdenvNoCC.mkDerivation {
   pname = "dm-mono";
@@ -14,13 +15,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-Xj6UmvH7tqW6xdobBxuafqc7TB1nrTFwHWv4DaZmwx8=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -m644 --target $out/share/fonts/truetype -D exports/*.ttf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Monospace typeface";
