From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] crispy-doom: add optional truecolor support
Date: Sat, 02 Aug 2025 11:15:39 +0000
Message-ID: <430346.patch.0361a0e9ce02@nixpkgs.nixlore.dev>
In-Reply-To: <430346@nixpkgs.nixlore.dev>
References: <430346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430346/commits/0361a0e9ce02c212c290b470bffbaa787fa7a5c6
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crispy-doom/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cr/crispy-doom/package.nix b/pkgs/by-name/cr/crispy-doom/package.nix
index 6a8802ea9307..dade280730bd 100644
--- a/pkgs/by-name/cr/crispy-doom/package.nix
+++ b/pkgs/by-name/cr/crispy-doom/package.nix
@@ -11,6 +11,8 @@
   SDL2_mixer,
   SDL2_net,
   zlib,
+
+  enableTruecolor ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     for script in $(grep -lr '^#!/usr/bin/env python3$'); do patchShebangs $script; done
   '';
 
+  configureFlags = lib.optional enableTruecolor [ "--enable-truecolor" ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
