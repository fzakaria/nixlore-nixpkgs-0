From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heaptrack: enable rustc-demangle
Date: Mon, 19 Jan 2026 10:04:24 +0000
Message-ID: <481593.patch.be2632cf57c5@nixpkgs.nixlore.dev>
In-Reply-To: <481593@nixpkgs.nixlore.dev>
References: <481593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481593/commits/be2632cf57c55ae70a62d2cbc0ea5014768b3e2f
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust is switching to their own symbol mangling convention (V0) which
requires dynamically loading the rustc-demangle library in heaptrack.

https://blog.rust-lang.org/2025/11/20/switching-to-v0-mangling-on-nightly/
---
 pkgs/by-name/he/heaptrack/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/he/heaptrack/package.nix b/pkgs/by-name/he/heaptrack/package.nix
index f19cbeeaf608..45a215482ea3 100644
--- a/pkgs/by-name/he/heaptrack/package.nix
+++ b/pkgs/by-name/he/heaptrack/package.nix
@@ -11,6 +11,7 @@
   sparsehash,
   zstd,
   kdePackages,
+  rustc-demangle,
 }:
 
 stdenv.mkDerivation {
@@ -38,6 +39,7 @@ stdenv.mkDerivation {
     libunwind
     sparsehash
     zstd
+    rustc-demangle
   ]
   ++ (with kdePackages; [
     qtbase
@@ -53,6 +55,11 @@ stdenv.mkDerivation {
     elfutils
   ];
 
+  postPatch = ''
+    substituteInPlace src/interpret/demangler.cpp \
+      --replace-fail "librustc_demangle.so" "${rustc-demangle}/lib/librustc_demangle.so"
+  '';
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     makeWrapper \
       $out/Applications/KDE/heaptrack_gui.app/Contents/MacOS/heaptrack_gui \
