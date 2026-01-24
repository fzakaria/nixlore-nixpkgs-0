From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] _3proxy: fix build with structuredAttrs and parallelBuilding
Date: Sat, 24 Jan 2026 19:38:10 +0000
Message-ID: <483445.patch.258571c1164c@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445/commits/258571c1164c6d5c12ce00b2c38237797c5162e9
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3proxy/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index 2403efe6b346..dc4705f49a85 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -5,32 +5,38 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "3proxy";
   version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "3proxy";
     repo = "3proxy";
-    tag = version;
-    sha256 = "sha256-uy6flZ1a7o02pr5O0pgl9zCjh8mE9W5JxotJeBMB16A=";
+    tag = finalAttrs.version;
+    hash = "sha256-uy6flZ1a7o02pr5O0pgl9zCjh8mE9W5JxotJeBMB16A=";
   };
 
   # They use 'install -s', that calls the native strip instead of the cross.
   # Don't strip binary on install, we strip it on fixup phase anyway.
   postPatch = ''
     substituteInPlace Makefile.Linux \
-      --replace "(INSTALL_BIN) -s" "(INSTALL_BIN)" \
-      --replace "/usr" ""
+      --replace-fail "(INSTALL_BIN) -s" "(INSTALL_BIN)" \
+      --replace-fail "/usr" ""
   '';
 
+  makefile = "Makefile.Linux";
+
   makeFlags = [
-    "-f Makefile.Linux"
     "INSTALL=install"
     "DESTDIR=${placeholder "out"}"
     "CC:=$(CC)"
   ];
 
+  # Makefile has race conditions between install targets (e.g., install-etc-dir
+  # and install-etc-default-config run in parallel but the latter depends on
+  # directories created by the former)
+  enableParallelInstalling = false;
+
   postInstall = ''
     rm -fr $out/var
   '';
@@ -49,4 +55,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ misuzu ];
   };
-}
+})
