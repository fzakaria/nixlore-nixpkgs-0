From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.fcgiwrap: fix build
Date: Sun, 18 Oct 2026 18:08:31 +0000
Message-ID: <575691.patch.1ac018685e42@nixpkgs.nixlore.dev>
In-Reply-To: <575691@nixpkgs.nixlore.dev>
References: <575691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575691/commits/1ac018685e4216c518767b7a145d4d7569e29ec8
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcgiwrap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fcgiwrap/package.nix b/pkgs/by-name/fc/fcgiwrap/package.nix
index a57dc313fe62..e2be9fa2ae5a 100644
--- a/pkgs/by-name/fc/fcgiwrap/package.nix
+++ b/pkgs/by-name/fc/fcgiwrap/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   fcgi,
   autoreconfHook,
   pkg-config,
@@ -20,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-fallthrough";
-  configureFlags = [
+  configureFlags = lib.optionals systemdSupport [
     "--with-systemd"
     "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
   ];
@@ -29,8 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
   ];
-  buildInputs = [
-    systemd
+  buildInputs = lib.optionals systemdSupport [ systemd ] ++ [
     fcgi
   ];
 
