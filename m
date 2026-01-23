From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balatro: add official icon
Date: Fri, 23 Jan 2026 03:35:08 +0000
Message-ID: <482912.patch.e9d668780703@nixpkgs.nixlore.dev>
In-Reply-To: <482912@nixpkgs.nixlore.dev>
References: <482912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482912/commits/e9d668780703fe9eaabb6476853c6c6f4487f6cd
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balatro/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index ec56a60e8bda..16e2d7e9beb0 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -1,4 +1,5 @@
 {
+  fetchurl,
   stdenv,
   lib,
   love,
@@ -22,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-DXX+FkrM8zEnNNSzesmHiN0V8Ljk+buLf5DE5Z3pP0c=";
   };
 
+  srcIcon = fetchurl {
+    name = "balatro.png";
+    url = "https://play-lh.googleusercontent.com/RSPv_SMlA3Lun8VHaJD7xCBQg29eCJR9sNJtZNJGlybVs8byYVLz4WnohrbLScC9srg";
+    hash = "sha256-GoStvXBYI8x5b8T0wwH5D5C3Kahu0ssCyOM8MoLxy8Q=";
+  };
+
   nativeBuildInputs = [
     p7zip
     copyDesktopItems
@@ -54,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   # 'official' way of doing it.
   installPhase = ''
     runHook preInstall
-    install -Dm444 $tmpdir/resources/textures/2x/balatro.png -t $out/share/icons/
+    install -Dm644 $srcIcon $out/share/icons/hicolor/scalable/apps/balatro.png
 
     cat ${lib.getExe love} $patchedExe > $out/share/Balatro
     chmod +x $out/share/Balatro
