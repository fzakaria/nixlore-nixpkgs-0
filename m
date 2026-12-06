From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] libsixel: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:54 +0000
Message-ID: <598343.patch.2bc1dbe4e298@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/2bc1dbe4e298487b4e629161e317259e2e68dbbc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsixel/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libsixel/package.nix b/pkgs/by-name/li/libsixel/package.nix
index 7fc985d72842..6ce083b57a75 100644
--- a/pkgs/by-name/li/libsixel/package.nix
+++ b/pkgs/by-name/li/libsixel/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-obzBZAknN3N7+Bvtd0+JHuXcemVb7wRv+Pt4VjS6Bck=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = lib.optionals withGd [
     gdk-pixbuf
     gd
@@ -60,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dpng=disabled"
   ];
 
+  # libsixel-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/libsixel-config
+  '';
+
   meta = {
     description = "SIXEL library for console graphics, and converter programs";
     homepage = "https://github.com/libsixel/libsixel";
