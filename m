From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] briar-desktop: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:19 +0000
Message-ID: <511832.patch.742753fcfbda@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/742753fcfbdae09b33b962e81dd1954cef9b603b
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/briar-desktop/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
index cd8431067551..a04d84fa0ea1 100644
--- a/pkgs/by-name/br/briar-desktop/package.nix
+++ b/pkgs/by-name/br/briar-desktop/package.nix
@@ -6,7 +6,7 @@
   libnotify,
   makeWrapper,
   tor,
-  p7zip,
+  _7zz,
   bash,
   writeScript,
   libGL,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
-    p7zip
+    _7zz
   ];
 
   installPhase = ''
@@ -53,8 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     # with one from Nixpkgs.
     cp ${briar-tor} ./tor
     for arch in {aarch64,armhf,x86_64}; do
-      7z a tor_linux-$arch.zip tor
-      7z a $out/lib/briar-desktop.jar tor_linux-$arch.zip
+      7zz a tor_linux-$arch.zip tor
+      chmod +w $out/lib/briar-desktop.jar
+      7zz a $out/lib/briar-desktop.jar tor_linux-$arch.zip
     done
   '';
 
