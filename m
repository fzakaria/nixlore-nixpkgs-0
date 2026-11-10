From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rebels-in-the-sky: fix build with system aws-lc
Date: Tue, 10 Nov 2026 23:19:06 +0000
Message-ID: <586459.patch.79eaf2657cdd@nixpkgs.nixlore.dev>
In-Reply-To: <586459@nixpkgs.nixlore.dev>
References: <586459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586459/commits/79eaf2657cdd8c677f8857786e87db118d80afba
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rebels-in-the-sky/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/rebels-in-the-sky/package.nix b/pkgs/by-name/re/rebels-in-the-sky/package.nix
index c7e995b3a0c5..441d34a63cac 100644
--- a/pkgs/by-name/re/rebels-in-the-sky/package.nix
+++ b/pkgs/by-name/re/rebels-in-the-sky/package.nix
@@ -7,6 +7,7 @@
   cmake,
   pkg-config,
   alsa-lib,
+  aws-lc,
   nix-update-script,
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -37,7 +38,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     rustPlatform.bindgenHook
   ];
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+  buildInputs = [
+    aws-lc
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
   nativeCheckInputs = [
     # Save system tests write to home dir
