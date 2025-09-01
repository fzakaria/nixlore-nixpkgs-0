From: "Qyriad" <qyriad@qyriad.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refind: install man pages
Date: Mon, 01 Sep 2025 11:05:42 +0000
Message-ID: <439147.patch.dd7ee73d7a4a@nixpkgs.nixlore.dev>
In-Reply-To: <439147@nixpkgs.nixlore.dev>
References: <439147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439147/commits/dd7ee73d7a4a7516751b30315b1159373fd902ea
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/refind/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
index 2a1bbada13a2..dbb7c622a76e 100644
--- a/pkgs/by-name/re/refind/package.nix
+++ b/pkgs/by-name/re/refind/package.nix
@@ -9,6 +9,7 @@
   withSbsigntool ? false, # currently, cross compiling sbsigntool is broken, so default to false
   sbsigntool,
   makeWrapper,
+  installShellFiles,
 }:
 
 let
@@ -45,6 +46,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-99k86A2na4bFZygeoiW2qHkHzob/dyM8k1elIsEVyPA=";
   };
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   patches = [
     # Removes hardcoded toolchain for aarch64, allowing successful aarch64 builds.
     ./0001-toolchain.patch
@@ -53,7 +59,11 @@ stdenv.mkDerivation rec {
     ./0002-preserve-dates.patch
   ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
   buildInputs = [ gnu-efi_3 ];
 
   hardeningDisable = [ "stackprotector" ];
@@ -111,6 +121,7 @@ stdenv.mkDerivation rec {
     # docs
     install -D -m0644 docs/refind/* $out/share/refind/docs/html/
     install -D -m0644 docs/Styles/* $out/share/refind/docs/Styles/
+    installManPage docs/man/*.8
     install -D -m0644 README.txt $out/share/refind/docs/README.txt
     install -D -m0644 NEWS.txt $out/share/refind/docs/NEWS.txt
     install -D -m0644 BUILDING.txt $out/share/refind/docs/BUILDING.txt
