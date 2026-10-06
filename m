From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbutils: install usbreset man page
Date: Tue, 06 Oct 2026 05:18:19 +0000
Message-ID: <570766.patch.e9219c3bab25@nixpkgs.nixlore.dev>
In-Reply-To: <570766@nixpkgs.nixlore.dev>
References: <570766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570766/commits/e9219c3bab256da5514669429e2d274e9b835b54
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/us/usbutils/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/us/usbutils/package.nix b/pkgs/by-name/us/usbutils/package.nix
index d2fd680436aa..dd790cdc00d2 100644
--- a/pkgs/by-name/us/usbutils/package.nix
+++ b/pkgs/by-name/us/usbutils/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   replaceVars,
   fetchpatch,
+  installShellFiles,
   meson,
   ninja,
   pkg-config,
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    installShellFiles
     meson
     ninja
     pkg-config
@@ -54,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     moveToOutput "bin/lsusb.py" "$python"
     install -Dm555 usbreset -t $out/bin
+    installManPage ../man/usbreset.1
   '';
 
   meta = {
