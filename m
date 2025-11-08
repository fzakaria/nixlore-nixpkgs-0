From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipp-usb: fix man page being installed into double PREFIX, use --replace-fail everywhere
Date: Sat, 08 Nov 2025 20:02:11 +0000
Message-ID: <459857.patch.f9d65f372b63@nixpkgs.nixlore.dev>
In-Reply-To: <459857@nixpkgs.nixlore.dev>
References: <459857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459857/commits/f9d65f372b638162f2e8174ef135bb0878c43994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ed34a26057d00ebcdb0b482f7ca3971f8a519ba)
---
 pkgs/by-name/ip/ipp-usb/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ip/ipp-usb/package.nix b/pkgs/by-name/ip/ipp-usb/package.nix
index c2350842ee2f..1adee0a56ffd 100644
--- a/pkgs/by-name/ip/ipp-usb/package.nix
+++ b/pkgs/by-name/ip/ipp-usb/package.nix
@@ -21,11 +21,13 @@ buildGoModule rec {
   postPatch = ''
     # rebuild with patched paths
     rm ipp-usb.8
-    substituteInPlace Makefile --replace "install: all" "install: man"
-    substituteInPlace systemd-udev/ipp-usb.service --replace "/sbin" "$out/bin"
-    for i in Makefile paths.go ipp-usb.8.md; do
-      substituteInPlace $i --replace "/usr" "$out"
-      substituteInPlace $i --replace "/var/ipp-usb" "/var/lib/ipp-usb"
+    substituteInPlace Makefile \
+      --replace-fail "install: all" "install: man" \
+      --replace-fail "/usr/" "/"
+    substituteInPlace systemd-udev/ipp-usb.service --replace-fail "/sbin" "$out/bin"
+    for i in paths.go ipp-usb.8.md; do
+      substituteInPlace $i --replace-fail "/usr" "$out"
+      substituteInPlace $i --replace-fail "/var/ipp-usb" "/var/lib/ipp-usb"
     done
   '';
 
@@ -43,7 +45,7 @@ buildGoModule rec {
   doInstallCheck = true;
 
   postInstall = ''
-    # to accomodate the makefile
+    # to accommodate the makefile
     cp $out/bin/ipp-usb .
     make install DESTDIR=$out
   '';
