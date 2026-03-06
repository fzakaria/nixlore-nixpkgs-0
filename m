From: "David Steigleiter" <dave-st@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shpool: darwin support
Date: Fri, 06 Mar 2026 23:52:45 +0000
Message-ID: <497401.patch.e389006f26c2@nixpkgs.nixlore.dev>
In-Reply-To: <497401@nixpkgs.nixlore.dev>
References: <497401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497401/commits/e389006f26c232ada828b7443171e1419131a6b6
X-GitHub-Login: Aridor2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shpool/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shpool/package.nix b/pkgs/by-name/sh/shpool/package.nix
index 62cf7ca2ba09..959dada5f2a0 100644
--- a/pkgs/by-name/sh/shpool/package.nix
+++ b/pkgs/by-name/sh/shpool/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   linux-pam,
@@ -18,16 +19,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-r1bYcf5SPHbrPgxCvfbZNVhGj/gX8K5ucd8PH0WMgb8=";
   };
 
-  postPatch = ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace systemd/shpool.service \
       --replace-fail '/usr/bin/shpool' "$out/bin/shpool"
   '';
 
   cargoHash = "sha256-BeMIasnEFqeoHhNAlj/uBMtMoZvrLjyWDKi0n8BaSnU=";
 
-  buildInputs = [
-    linux-pam
-  ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ linux-pam ];
 
   # The majority of tests rely on impure environment
   # (such as systemd socket, ssh socket), and some of them
@@ -35,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # tried skipping them but failed
   doCheck = false;
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm444 systemd/shpool.service -t $out/lib/systemd/user
     install -Dm444 systemd/shpool.socket -t $out/lib/systemd/user
   '';
@@ -51,6 +50,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "shpool";
     maintainers = with lib.maintainers; [ aleksana ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
