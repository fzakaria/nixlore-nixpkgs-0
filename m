From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnulib: add missing install hooks
Date: Tue, 27 Oct 2026 13:54:53 +0000
Message-ID: <579661.patch.9cee42e981bb@nixpkgs.nixlore.dev>
In-Reply-To: <579661@nixpkgs.nixlore.dev>
References: <579661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579661/commits/9cee42e981bbf7e98445bd0a074962106e0482c3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnulib/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gn/gnulib/package.nix b/pkgs/by-name/gn/gnulib/package.nix
index b6b4756fdd0e..48a7df32030c 100644
--- a/pkgs/by-name/gn/gnulib/package.nix
+++ b/pkgs/by-name/gn/gnulib/package.nix
@@ -26,10 +26,14 @@ stdenv.mkDerivation {
   strictDeps = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp -r * $out/
     ln -s $out/lib $out/include
     ln -s $out/gnulib-tool $out/bin/
+
+    runHook postInstall
   '';
 
   # do not change headers to not update all vendored build files
