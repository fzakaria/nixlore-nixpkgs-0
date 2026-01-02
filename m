From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xsane: fix build with gcc 15
Date: Fri, 02 Jan 2026 08:35:45 +0000
Message-ID: <476164.patch.0495ae9a08b1@nixpkgs.nixlore.dev>
In-Reply-To: <476164@nixpkgs.nixlore.dev>
References: <476164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476164/commits/0495ae9a08b16ef31593358a2b79373c21ceff56
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsane/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xs/xsane/package.nix b/pkgs/by-name/xs/xsane/package.nix
index 574504608a66..0e953e621821 100644
--- a/pkgs/by-name/xs/xsane/package.nix
+++ b/pkgs/by-name/xs/xsane/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
         { name, hash }:
         fetchpatch {
           inherit name hash;
-          url = "https://src.fedoraproject.org/rpms/xsane/raw/846ace0a29063335c708b01e9696eda062d7459c/f/${name}";
+          url = "https://src.fedoraproject.org/rpms/xsane/raw/67c7f6591398ab46f71ba4f0eb33cb0539e56a4b/f/${name}";
         };
     in
     map fetchFedoraPatch [
@@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
         name = "0001-Follow-new-convention-for-registering-gimp-plugin.patch";
         hash = "sha256-yOY7URyc8HEHHynvdcZAV1Pri31N/rJ0ddPavOF5zLw=";
       }
+      {
+        name = "0001-replace-gtk_timeout-with-g_timeout.patch";
+        hash = "sha256-OMeukfbpagK05HI2R/2Gxrvk2nfrDK8ZmLmw0a6o10k=";
+      }
       {
         name = "xsane-0.995-close-fds.patch";
         hash = "sha256-qE7larHpBEikz6OaOQmmi9jl6iQxy/QM7iDg9QrVV1o=";
@@ -107,6 +111,10 @@ stdenv.mkDerivation rec {
         name = "xsane-configure-c99.patch";
         hash = "sha256-ukaNGgzCGiQwbOzSguAqBIKOUzXofSC3lct812U/8gY=";
       }
+      {
+        name = "xsane-gcc15-c23.patch";
+        hash = "sha256-a1ZkVufpbwqL/bCFE2w44PoR42chl8aoRqeOP6L74Uw=";
+      }
     ];
 
   preConfigure = ''
