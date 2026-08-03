From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] questdb: 9.3.5 -> 9.4.3
Date: Mon, 03 Aug 2026 05:21:20 +0000
Message-ID: <548681.patch.8538a1420cac@nixpkgs.nixlore.dev>
In-Reply-To: <548681@nixpkgs.nixlore.dev>
References: <548681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548681/commits/8538a1420cac0ce9bc209ba1bbbf6ad70a5b0630
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/questdb/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/questdb/package.nix b/pkgs/by-name/qu/questdb/package.nix
index 6ee0f8055619..ea5d0fde45ca 100644
--- a/pkgs/by-name/qu/questdb/package.nix
+++ b/pkgs/by-name/qu/questdb/package.nix
@@ -1,6 +1,6 @@
 {
   fetchurl,
-  jdk17_headless,
+  jdk25_headless,
   lib,
   makeBinaryWrapper,
   stdenv,
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "questdb";
-  version = "9.3.5";
+  version = "9.4.3";
 
   src = fetchurl {
     url = "https://github.com/questdb/questdb/releases/download/${finalAttrs.version}/questdb-${finalAttrs.version}-no-jre-bin.tar.gz";
-    hash = "sha256-TvymN030Q9k9qPbBvrtHcOjT9KILw0tzCle1pdI7Bj8=";
+    hash = "sha256-f8EaA7jiq4UxQia3sQvtVN/v4dh8fsg26FyK1hdefVw=";
   };
 
   nativeBuildInputs = [
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp questdb.jar $out/share/java
 
     ln -s $out/share/java/questdb.jar $out/bin
-    wrapProgram $out/bin/questdb.sh --set JAVA_HOME "${jdk17_headless}"
+    wrapProgram $out/bin/questdb.sh --set JAVA_HOME "${jdk25_headless}"
 
     runHook postInstall
   '';
