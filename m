From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bzip3: Fix static build
Date: Wed, 08 Apr 2026 08:20:34 +0000
Message-ID: <507818.patch.5946a673fb54@nixpkgs.nixlore.dev>
In-Reply-To: <507818@nixpkgs.nixlore.dev>
References: <507818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507818/commits/5946a673fb548678f7cacce34ac8a505591f3ef4
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bz/bzip3/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/bz/bzip3/package.nix b/pkgs/by-name/bz/bzip3/package.nix
index e70cb63a5a95..218603accb02 100644
--- a/pkgs/by-name/bz/bzip3/package.nix
+++ b/pkgs/by-name/bz/bzip3/package.nix
@@ -1,4 +1,5 @@
 {
+  binutils,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -7,6 +8,22 @@
   testers,
 }:
 
+let
+  # (same workaround as in capnproto package)
+  #
+  # HACK: work around https://github.com/NixOS/nixpkgs/issues/177129
+  # Though this is an issue between Clang and GCC,
+  # so it may not get fixed anytime soon...
+  empty-libgcc_eh = stdenv.mkDerivation {
+    pname = "empty-libgcc_eh";
+    version = "0";
+    dontUnpack = true;
+    installPhase = ''
+      mkdir -p "$out"/lib
+      "${binutils}"/bin/ar r "$out"/lib/libgcc_eh.a
+    '';
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bzip3";
   version = "1.5.3";
@@ -37,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isStatic [ empty-libgcc_eh ];
+
   configureFlags = [
     "--disable-arch-native"
   ]
