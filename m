From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmputil: Add missing dependencies
Date: Tue, 10 Nov 2026 12:37:33 +0000
Message-ID: <586073.patch.cd6f54009bf0@nixpkgs.nixlore.dev>
In-Reply-To: <586073@nixpkgs.nixlore.dev>
References: <586073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586073/commits/cd6f54009bf003781bd1b7d9c304d373778c8d6b
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570938 (aws-lc)
Part of: #570943 (oniguruma)
---
 pkgs/by-name/bm/bmputil/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
index a253d8aa90cf..d55d63c6f954 100644
--- a/pkgs/by-name/bm/bmputil/package.nix
+++ b/pkgs/by-name/bm/bmputil/package.nix
@@ -7,6 +7,8 @@
   versionCheckHook,
   udevCheckHook,
   pkg-config,
+  aws-lc,
+  oniguruma,
   udev,
 }:
 rustPlatform.buildRustPackage rec {
@@ -25,6 +27,8 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    aws-lc
+    oniguruma
     udev
   ];
 
