From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/61] screen-pipe: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:34 +0000
Message-ID: <447364.patch.f86b1e9a0fad@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/f86b1e9a0fad00a5d3dcc008ddba0e3c5d5f013f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen-pipe/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
index a54576c598a1..c26a380f77f5 100644
--- a/pkgs/by-name/sc/screen-pipe/package.nix
+++ b/pkgs/by-name/sc/screen-pipe/package.nix
@@ -11,7 +11,6 @@
   stdenv,
   alsa-lib,
   xorg,
-  apple-sdk_12,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "screen-pipe";
@@ -48,9 +47,6 @@ rustPlatform.buildRustPackage rec {
     openssl
     sqlite
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_12
-  ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     xorg.libxcb
