From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inconsolata: use stdenvNoCC, minimize git checkout
Date: Fri, 26 Dec 2025 21:47:12 +0000
Message-ID: <474444.patch.d9ecf5f083d2@nixpkgs.nixlore.dev>
In-Reply-To: <474444@nixpkgs.nixlore.dev>
References: <474444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474444/commits/d9ecf5f083d20c05aab0cdfe86385326ba4b3088
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inconsolata/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/inconsolata/package.nix b/pkgs/by-name/in/inconsolata/package.nix
index 99dfbbfe37b7..07235d816716 100644
--- a/pkgs/by-name/in/inconsolata/package.nix
+++ b/pkgs/by-name/in/inconsolata/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "inconsolata";
   version = "3.001";
 
@@ -12,11 +12,14 @@ stdenv.mkDerivation {
     owner = "google";
     repo = "fonts";
     rev = "0f203e3740b5eb77e0b179dff1e5869482676782";
-    sha256 = "sha256-Q8eUJ0mkoB245Ifz5ulxx61x4+AqKhG0uqhWF2nSLpw=";
+    hash = "sha256-4+aIjVO9/L4mCWGYqL1drFehHZTjRL25vTwh3c7GoFk=";
+    rootDir = "ofl/inconsolata";
   };
 
   installPhase = ''
-    install -m644 --target $out/share/fonts/truetype/inconsolata -D $src/ofl/inconsolata/static/*.ttf $src/ofl/inconsolata/*.ttf
+    runHook preInstall
+    install -m644 --target $out/share/fonts/truetype/inconsolata -D static/*.ttf *.ttf
+    runHook postInstall
   '';
 
   meta = {
