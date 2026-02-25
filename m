From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] minimal-bootstrap.gnugrep-static: distinguish build and host bash
Date: Wed, 25 Feb 2026 18:18:59 +0000
Message-ID: <494106.patch.36619b50c004@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106/commits/36619b50c004ecf3094258d48298b012dd80ee76
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix       | 1 +
 .../os-specific/linux/minimal-bootstrap/gnugrep/static.nix | 7 ++++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index c377cf4d9273..6bdd338b364d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -193,6 +193,7 @@ lib.makeScope
         };
 
         gnugrep-static = callPackage ./gnugrep/static.nix {
+          bash-build = bash;
           gcc = gcc-latest;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
index 7680ce122fa4..d8ecd6fcf2a4 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
@@ -3,6 +3,7 @@
   buildPlatform,
   hostPlatform,
   fetchurl,
+  bash-build,
   bash,
   gcc,
   binutils,
@@ -24,7 +25,7 @@ let
     hash = "sha256-JkmyfA6Q5jLq3NdXvgbG6aT0jZQd5R58D4P/dkCKB7k=";
   };
 in
-bash.runCommand "${pname}-${version}"
+bash-build.runCommand "${pname}-${version}"
   {
     inherit pname version;
 
@@ -62,6 +63,10 @@ bash.runCommand "${pname}-${version}"
     tar xf ${src}
     cd grep-${version}
 
+    # Patch
+    # Drop dependency on build bash
+    sed -i '1c\\#!${lib.getExe bash}' src/egrep.sh
+
     # Configure
     bash ./configure \
       --prefix=$out \
