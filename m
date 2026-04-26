From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] bcachefs-tools: don't assume `modprobe` is in the PATH
Date: Sun, 26 Apr 2026 11:48:13 +0000
Message-ID: <513678.patch.ffb69b495321@nixpkgs.nixlore.dev>
In-Reply-To: <513678@nixpkgs.nixlore.dev>
References: <513678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513678/commits/ffb69b4953218ddcef3b9ddcf7d33b62218a1853
X-GitHub-Login: AngelPone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was kind of non-obvious to figure out. See
https://github.com/koverstreet/bcachefs-tools/issues/521 upstream for
more information.

I don't know if there are downsides to making this package depend on
`kmod`.

(cherry picked from commit 0f6baead66be396579d84de743825a3f07e512d0)
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 1ce6bd467a7a..d39098774fb0 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -6,6 +6,7 @@
   libuuid,
   libsodium,
   keyutils,
+  kmod,
   liburcu,
   zlib,
   libaio,
@@ -45,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace Makefile \
       --replace-fail "target/release/bcachefs" "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/release/bcachefs"
+
+    substituteInPlace src/commands/mount.rs \
+      --replace-fail 'std::process::Command::new("modprobe")' 'std::process::Command::new("${lib.getExe' kmod "modprobe"}")'
   '';
 
   nativeBuildInputs = [
