From: "Ruben Hoenle" <git@hoenle.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freac: add missing encoders
Date: Sat, 15 Aug 2026 21:08:27 +0000
Message-ID: <553120.patch.f753bf2bbe88@nixpkgs.nixlore.dev>
In-Reply-To: <553120@nixpkgs.nixlore.dev>
References: <553120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553120/commits/f753bf2bbe8839ebead1c3887c0c1b97e4ed3b3a
X-GitHub-Login: rubenhoenle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freac/package.nix | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
index c323a26a836c..688ee6fe8179 100644
--- a/pkgs/by-name/fr/freac/package.nix
+++ b/pkgs/by-name/fr/freac/package.nix
@@ -4,6 +4,14 @@
   fetchFromGitHub,
 
   boca,
+  makeWrapper,
+  faac,
+  faad2,
+  flac,
+  lame,
+  libopus,
+  libvorbis,
+  mpg123,
   smooth,
   systemd,
   wrapGAppsHook3,
@@ -34,7 +42,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = {
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/freac \
+    --prefix LD_LIBRARY_PATH : "${
+      lib.makeLibraryPath [
+        lame
+        flac
+        faac
+        faad2
+        libvorbis
+        libopus
+        mpg123
+      ]
+    }"
+  '';
+
+  meta = with lib; {
     description = "Audio converter and CD ripper with support for various popular formats and encoders";
     license = lib.licenses.gpl2Plus;
     homepage = "https://www.freac.org/";
