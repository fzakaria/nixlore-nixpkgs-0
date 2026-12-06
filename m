From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] numworks-epsilon: 23.2.3 -> 26.1.0
Date: Sun, 06 Dec 2026 19:10:08 +0000
Message-ID: <598420.patch.f39612d23847@nixpkgs.nixlore.dev>
In-Reply-To: <598420@nixpkgs.nixlore.dev>
References: <598420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598420/commits/f39612d2384749396cd0341dd4cd2dd96bbaac9d
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-epsilon/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/nu/numworks-epsilon/package.nix b/pkgs/by-name/nu/numworks-epsilon/package.nix
index bebf15aac0b2..ea71a26a806e 100644
--- a/pkgs/by-name/nu/numworks-epsilon/package.nix
+++ b/pkgs/by-name/nu/numworks-epsilon/package.nix
@@ -14,15 +14,15 @@
   copyDesktopItems,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "numworks-epsilon";
-  version = "23.2.3";
+  version = "26.1.0";
 
   src = fetchFromGitHub {
     owner = "numworks";
     repo = "epsilon";
-    rev = version;
-    hash = "sha256-w9ddcULE1MrGnYcXA0qOg1elQv/eBhcXqhMSjWT3Bkk=";
+    rev = "c2c8d18d1c656ae2b8c058a0ff75dd61c1c201cf";
+    hash = "sha256-bJZi1GG31mfd0NUp+ERth/gAi/qSCNrTU7xsXdufUKA=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "PLATFORM=simulator"
+    "epsilon.bin"
   ];
 
   enableParallelBuilding = true;
@@ -50,10 +51,10 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/bin
-    cp ./output/release/simulator/linux/epsilon.bin $out/bin/epsilon
+    cp ./epsilon/output/release/linux/epsilon.bin $out/bin/epsilon
 
     # Build the logo
-    assets="$src/ion/src/simulator/assets"
+    assets="$src/shared/ion/src/simulator/assets"
     logo_dir="$out/share/icons/hicolor/scalable/apps"
     logo="$logo_dir/numworks.svg"
     mkdir -p "$logo_dir"
@@ -62,7 +63,7 @@ stdenv.mkDerivation rec {
     grep '<svg' "$assets/logo.svg" > "$logo"
 
     # Insert path from logo mask and change color
-    grep path "$assets/icon_mask.svg" | sed 's/fill="[^"]*"/fill="#edb14b"/' >> "$logo"
+    grep path "$assets/icon_mask.svg" | sed 's/fill="[^"]*"/fill="#ffb734"/' >> "$logo"
 
     # Add remainder of logo
     grep -v '<svg' "$assets/logo.svg" >> "$logo"
