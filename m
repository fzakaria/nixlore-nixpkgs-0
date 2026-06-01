From: "Salva" <salva.hg01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] oo7-server: add option to use wrapped daemon
Date: Mon, 01 Jun 2026 05:40:27 +0000
Message-ID: <526624.patch.45b80cfb9922@nixpkgs.nixlore.dev>
In-Reply-To: <526624@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624/commits/45b80cfb9922ba89b1b60b2eb0ec649878e22649
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oo/oo7-server/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/oo/oo7-server/package.nix b/pkgs/by-name/oo/oo7-server/package.nix
index 4c5cae927acd..b6dd7cf7ff54 100644
--- a/pkgs/by-name/oo/oo7-server/package.nix
+++ b/pkgs/by-name/oo/oo7-server/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   cargo,
   meson,
   ninja,
@@ -8,6 +9,7 @@
   rustc,
   stdenv,
   systemdLibs,
+  useWrappedDaemon ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "oo7-server";
@@ -29,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     systemdLibs
   ];
 
+  postFixup = lib.optionalString useWrappedDaemon ''
+    substituteInPlace "$out/share/systemd/user/oo7-daemon.service" \
+      --replace-fail "$out/libexec/oo7-daemon" "/run/wrappers/bin/oo7-daemon"
+  '';
+
   meta = {
     inherit (oo7.meta)
       homepage
