From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cups: modernize --replace usage
Date: Tue, 09 Jun 2026 02:51:34 +0000
Message-ID: <529745.patch.2dec9be96545@nixpkgs.nixlore.dev>
In-Reply-To: <529745@nixpkgs.nixlore.dev>
References: <529745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529745/commits/2dec9be96545810722996373eaaadabb08d04eee
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 5d6c273355f8..0a45b8a4aa03 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace cups/testfile.c \
-      --replace 'cupsFileFind("cat", "/bin' 'cupsFileFind("cat", "${coreutils}/bin'
+      --replace-fail 'cupsFileFind("cat", "/bin' 'cupsFileFind("cat", "${coreutils}/bin'
 
       # The cups.socket unit shouldn't be part of cups.service: stopping the
       # service would stop the socket and break subsequent socket activations.
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
       (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12")
       ''
         substituteInPlace backend/usb-darwin.c \
-          --replace "kIOMainPortDefault" "kIOMasterPortDefault"
+          --replace-fail "kIOMainPortDefault" "kIOMasterPortDefault"
       '';
 
   nativeBuildInputs = [
@@ -160,13 +160,13 @@ stdenv.mkDerivation (finalAttrs: {
         -i "$dev/bin/cups-config"
 
     for f in "$out"/lib/systemd/system/*; do
-      substituteInPlace "$f" --replace "$lib/$libexec" "$out/$libexec"
+      substituteInPlace "$f" --replace-quiet "$lib/$libexec" "$out/$libexec"
     done
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     # Use xdg-open when on Linux
     substituteInPlace "$out"/share/applications/cups.desktop \
-      --replace "Exec=htmlview" "Exec=xdg-open"
+      --replace-fail "Exec=htmlview" "Exec=xdg-open"
   '';
 
   passthru.tests = {
