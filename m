From: "Joshua Baker" <joshuakb2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvs: build with openssh
Date: Wed, 03 Dec 2025 09:03:31 +0000
Message-ID: <467408.patch.07fe4dcc5b40@nixpkgs.nixlore.dev>
In-Reply-To: <467408@nixpkgs.nixlore.dev>
References: <467408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467408/commits/07fe4dcc5b4084b91463bf1ea7857426a3a0db12
X-GitHub-Login: joshuakb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without openssh, cvs tries to use rsh to access remote repositories,
and other modern distributions (Ubuntu for example) build with openssh.
---
 pkgs/by-name/cv/cvs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cv/cvs/package.nix b/pkgs/by-name/cv/cvs/package.nix
index 6108d1fc3bc3..0c747926a33f 100644
--- a/pkgs/by-name/cv/cvs/package.nix
+++ b/pkgs/by-name/cv/cvs/package.nix
@@ -6,6 +6,7 @@
   texinfo,
   nano,
   autoreconfHook,
+  openssh,
 }:
 
 let
@@ -48,6 +49,7 @@ stdenv.mkDerivation {
 
   configureFlags = [
     "--with-editor=${nano}/bin/nano"
+    "--with-rsh=${openssh}/bin/ssh"
 
     # Required for cross-compilation.
     "cvs_cv_func_printf_ptr=yes"
