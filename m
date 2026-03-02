From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zim-tools: disable werror
Date: Mon, 02 Mar 2026 05:23:58 +0000
Message-ID: <495709.patch.2020da251fa6@nixpkgs.nixlore.dev>
In-Reply-To: <495709@nixpkgs.nixlore.dev>
References: <495709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495709/commits/2020da251fa67b3e4a73e8b876e856528a7903a2
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to libzim deprecated some functions, which caused the build
of zim-tools to fail.
---
 pkgs/by-name/zi/zim-tools/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/zi/zim-tools/package.nix b/pkgs/by-name/zi/zim-tools/package.nix
index 9dcf8baa538d..9e27a70b7f94 100644
--- a/pkgs/by-name/zi/zim-tools/package.nix
+++ b/pkgs/by-name/zi/zim-tools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   meson,
   ninja,
   pkg-config,
@@ -33,6 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix_build_with_icu76.patch
   ];
 
+  postPatch = ''
+    # Disable werror, since the use of deprecated functions in libzim causes the build to fail
+    substituteInPlace meson.build \
+      --replace-fail "'werror=true', " ""
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -52,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [ gtest ];
   doCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Various ZIM command line tools";
     homepage = "https://github.com/openzim/zim-tools";
