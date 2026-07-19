From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] far2l: 2.9.0 -> 2.9.0-unstable-06-09-2026
Date: Sun, 19 Jul 2026 10:44:15 +0000
Message-ID: <543477.patch.33a2d16b5524@nixpkgs.nixlore.dev>
In-Reply-To: <543477@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477/commits/33a2d16b5524679d094f37e7478ce6de74745dd7
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/fa/far2l/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index c23ec05615c5..37a695a859bb 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -18,6 +18,9 @@
   gnutar,
   p7zip,
   xz,
+  nix-update-script,
+
+  # Backend options
   withTTYX ? true,
   libx11,
   withGUI ? true,
@@ -44,13 +47,13 @@
 
 stdenv.mkDerivation rec {
   pname = "far2l";
-  version = "2.9.0";
+  version = "2.9.0-unstable-06-09-2026";
 
   src = fetchFromGitHub {
     owner = "elfmz";
     repo = "far2l";
-    tag = "v_${version}";
-    hash = "sha256-9mSi3gqZ2jpgUawD3Jr2Pmn1shLpySuFCh4iOZe7CO8=";
+    rev = "1d45c50547f4459c13f3613cb89b09bf8d6139b1";
+    hash = "sha256-/AxtL7L6YYKFrtdsUXiBQ1ljuqCBymkdajeMB2xlVrM=";
   };
 
   nativeBuildInputs = [
@@ -126,6 +129,8 @@ stdenv.mkDerivation rec {
       --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = "--version=branch=master"; };
+
   meta = {
     description = "Linux port of FAR Manager v2, a program for managing files and archives in Windows operating systems";
     homepage = "https://github.com/elfmz/far2l";
