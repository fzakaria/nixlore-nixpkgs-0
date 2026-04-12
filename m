From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemesh: fix build on darwin
Date: Sun, 12 Apr 2026 08:30:29 +0000
Message-ID: <509208.patch.0acc864e5293@nixpkgs.nixlore.dev>
In-Reply-To: <509208@nixpkgs.nixlore.dev>
References: <509208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509208/commits/0acc864e52937a890470eeb33447bf73b4746f31
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemesh/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/schemesh/package.nix b/pkgs/by-name/sc/schemesh/package.nix
index 6d7b5f8344ba..22f234cc79d1 100644
--- a/pkgs/by-name/sc/schemesh/package.nix
+++ b/pkgs/by-name/sc/schemesh/package.nix
@@ -20,6 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Tt3pxzti/Vv5JiP0kiplv6gOPiFU75tKoKyvpEPPztw=";
   };
 
+  postPatch = ''
+    # https://github.com/cosmos72/schemesh/commit/696ba7c24737cd436bb4d8bfa9ec1ea517681403
+    substituteInPlace c/dir.c --replace-fail PATH_MAX 1024
+  '';
+
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # error initializing POSIX subsystem: dup2(0, tty_fd) failed with error Bad file descriptor
+    ulimit -n 128
+  '';
+
   buildInputs = [
     chez
     libuuid
@@ -30,12 +40,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "prefix=$(out)" ];
 
+  # Chez Scheme .so files are fasl (compiled Scheme) not ELF/Mach-O;
+  # stripping them corrupts the fasl header, causing "incompatible fasl-object version"
+  dontStrip = true;
+
   meta = {
     description = "A Unix shell and Lisp REPL, fused together";
     homepage = "https://github.com/cosmos72/schemesh";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.sikmir ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "schemesh";
   };
 })
