From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volk: remove gcc wrapper
Date: Thu, 15 Jan 2026 11:19:40 +0000
Message-ID: <480340.patch.ea415ea7994c@nixpkgs.nixlore.dev>
In-Reply-To: <480340@nixpkgs.nixlore.dev>
References: <480340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480340/commits/ea415ea7994c4a03e95c24805301fd50dbebd4bd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volk/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/vo/volk/package.nix b/pkgs/by-name/vo/volk/package.nix
index ec9c48351f4a..747bcd322a66 100644
--- a/pkgs/by-name/vo/volk/package.nix
+++ b/pkgs/by-name/vo/volk/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   python3,
+  removeReferencesTo,
   enableModTool ? true,
 }:
 
@@ -25,8 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     python3
     python3.pkgs.mako
+    removeReferencesTo
   ];
 
+  # Don't embed the path to stdenv.cc in the output, see:
+  #
+  # - https://github.com/gnuradio/volk/blob/v3.2.0/lib/constants.c.in#L37-L41
+  # - https://github.com/gnuradio/volk/blob/v3.2.0/lib/CMakeLists.txt#L403-L405
+  postInstall = ''
+    remove-references-to -t ${stdenv.cc} $(readlink -f "''${!outputLib}"/lib/libvolk${stdenv.hostPlatform.extensions.sharedLibrary})
+  '';
+
   doCheck = true;
 
   meta = {
