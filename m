From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub4dos: remove broken package
Date: Thu, 05 Feb 2026 13:40:20 +0000
Message-ID: <487237.patch.b67ec7338ce3@nixpkgs.nixlore.dev>
In-Reply-To: <487237@nixpkgs.nixlore.dev>
References: <487237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487237/commits/b67ec7338ce380d8e64f8f74b7fa76facdd4f15c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grub4dos has been marked broken since NixOS 24.05 and remains unfixed.
Per RFC 180, packages broken for a full release cycle are subject
to removal.

https://github.com/NixOS/rfcs/pull/180
---
 pkgs/tools/misc/grub4dos/default.nix | 56 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 pkgs/top-level/all-packages.nix      |  4 --
 3 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/tools/misc/grub4dos/default.nix

diff --git a/pkgs/tools/misc/grub4dos/default.nix b/pkgs/tools/misc/grub4dos/default.nix
deleted file mode 100644
index 473dc8b2aceb..000000000000
--- a/pkgs/tools/misc/grub4dos/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nasm,
-}:
-
-let
-  arch =
-    if stdenv.hostPlatform.isi686 then
-      "i386"
-    else if stdenv.hostPlatform.isx86_64 then
-      "x86_64"
-    else
-      throw "Unknown architecture";
-in
-stdenv.mkDerivation {
-  pname = "grub4dos";
-  version = "0.4.6a-2019-05-12";
-
-  src = fetchFromGitHub {
-    owner = "chenall";
-    repo = "grub4dos";
-    rev = "e8224a2d20760139ffaeafa07838e2c3c54de783";
-    sha256 = "0i7n71za43qnlsxfvjrv1z5g1w5jl9snpbnas7rw97rry7cgyswf";
-  };
-
-  nativeBuildInputs = [ nasm ];
-
-  hardeningDisable = [ "stackprotector" ];
-
-  configureFlags = [ "--host=${arch}-pc-linux-gnu" ];
-
-  postInstall = ''
-    mv $out/lib/grub/${arch}-pc/* $out/lib/grub
-    rmdir $out/lib/grub/${arch}-pc
-    chmod +x $out/lib/grub/bootlace.com
-  '';
-
-  dontStrip = true;
-  dontPatchELF = true;
-
-  # make[2]: *** No rule to make target 'pre_stage2_fullsize', needed by 'all-am'.  Stop.
-  enableParallelBuilding = false;
-
-  meta = {
-    homepage = "http://grub4dos.chenall.net/";
-    description = "GRUB for DOS is the dos extension of GRUB";
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-    # Needs a port to modern binutils:
-    #   https://github.com/chenall/grub4dos/issues/160
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 70cfdeb0ebca..fcbc0c35decf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -823,6 +823,7 @@ mapAliases {
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
+  grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   gscrabble = throw "'gscrabble' has been removed, as it is unmaintained upstream, and broken in nixpkgs"; # Added 2026-01-03
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
   gtkcord4 = throw "'gtkcord4' has been renamed to/replaced by 'dissent'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a985cf429e7..e37e8ce15528 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2601,10 +2601,6 @@ with pkgs;
     grubPlatform = "xen";
   };
 
-  grub4dos = callPackage ../tools/misc/grub4dos {
-    stdenv = stdenv_32bit;
-  };
-
   gruut = with python3.pkgs; toPythonApplication gruut;
 
   gruut-ipa = with python3.pkgs; toPythonApplication gruut-ipa;
