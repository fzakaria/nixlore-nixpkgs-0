From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapp: use patchelf 0.15.2
Date: Thu, 29 Oct 2026 19:04:33 +0000
Message-ID: <580636.patch.90e37a517a91@nixpkgs.nixlore.dev>
In-Reply-To: <580636@nixpkgs.nixlore.dev>
References: <580636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580636/commits/90e37a517a91a33d19e1d97e24da577c7f0f689d
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keymapp/linux.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ke/keymapp/linux.nix b/pkgs/by-name/ke/keymapp/linux.nix
index 2bbc75904008..fbf24b3ac92b 100644
--- a/pkgs/by-name/ke/keymapp/linux.nix
+++ b/pkgs/by-name/ke/keymapp/linux.nix
@@ -11,6 +11,8 @@
   version,
   src,
   meta,
+  patchelf,
+  fetchurl,
   ...
 }:
 stdenv.mkDerivation {
@@ -23,6 +25,18 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     copyDesktopItems
+    # patchelf 0.19.2 corrupts the binary (NixOS/nixpkgs#577387).
+    # FIXME: drop this override once a patchelf release contains
+    # https://github.com/NixOS/patchelf/pull/672.
+    (patchelf.overrideAttrs (
+      finalAttrs: _: {
+        version = "0.15.2";
+        src = fetchurl {
+          url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+          hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+        };
+      }
+    ))
     autoPatchelfHook
     wrapGAppsHook4
   ];
