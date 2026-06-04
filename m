From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pigz: split outputs
Date: Thu, 04 Jun 2026 20:17:33 +0000
Message-ID: <528109.patch.ec0bef96ec32@nixpkgs.nixlore.dev>
In-Reply-To: <528109@nixpkgs.nixlore.dev>
References: <528109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528109/commits/ec0bef96ec323f16e2c343e8e4456911fa7262d0
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc https://github.com/NixOS/nixpkgs/issues/515268
---
 pkgs/by-name/pi/pigz/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pigz/package.nix b/pkgs/by-name/pi/pigz/package.nix
index bf8de155a7f6..7d0b5d81e9ab 100644
--- a/pkgs/by-name/pi/pigz/package.nix
+++ b/pkgs/by-name/pi/pigz/package.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isLinux util-linux;
 
   makeFlags = [ "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc" ];
@@ -32,9 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 pigz "$out/bin/pigz"
     ln -s pigz "$out/bin/unpigz"
-    install -Dm755 pigz.1 "$out/share/man/man1/pigz.1"
-    ln -s pigz.1 "$out/share/man/man1/unpigz.1"
-    install -Dm755 pigz.pdf "$out/share/doc/pigz/pigz.pdf"
+    install -Dm755 pigz.1 "$man/share/man/man1/pigz.1"
+    ln -s pigz.1 "$man/share/man/man1/unpigz.1"
+    install -Dm755 pigz.pdf "$doc/share/doc/pigz/pigz.pdf"
 
     runHook postInstall
   '';
