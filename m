From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqmi: disable gtk_doc meson flag in cross case
Date: Fri, 08 May 2026 10:04:03 +0000
Message-ID: <518000.patch.cfaaffdf5457@nixpkgs.nixlore.dev>
In-Reply-To: <518000@nixpkgs.nixlore.dev>
References: <518000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518000/commits/cfaaffdf54579312e03691d715d9f09d177956d1
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unbreaks the ModemManager (and by this, NetworkManager) cross
build, which is used in the nixos-apple-silicon installer if building
on x86_64-linux.
---
 pkgs/by-name/li/libqmi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
index 9496dfd36be8..9df560b9e466 100644
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     "-Dudevdir=${placeholder "out"}/lib/udev"
-    (lib.mesonBool "gtk_doc" withIntrospection)
+    (lib.mesonBool "gtk_doc" (stdenv.hostPlatform == stdenv.buildPlatform))
     (lib.mesonBool "introspection" withIntrospection)
     (lib.mesonBool "man" withMan)
     (lib.mesonBool "qrtr" withIntrospection)
