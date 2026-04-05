From: "Jennings Zhang" <dev@sl.jennin.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emissary: add wayland dependencies
Date: Sun, 05 Apr 2026 22:31:24 +0000
Message-ID: <507091.patch.37244fc3b6ff@nixpkgs.nixlore.dev>
In-Reply-To: <507091@nixpkgs.nixlore.dev>
References: <507091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507091/commits/37244fc3b6ff8596a8e9f0a42df4801c5222a15f
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emissary/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
index 8f4293038f95..75df1f462851 100644
--- a/pkgs/by-name/em/emissary/package.nix
+++ b/pkgs/by-name/em/emissary/package.nix
@@ -2,9 +2,14 @@
   rustPlatform,
   fetchFromGitHub,
   lib,
+  stdenv,
   pkg-config,
   openssl,
   fontconfig,
+
+  libGL,
+  libxkbcommon,
+  wayland,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "emissary";
@@ -27,6 +32,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fontconfig
   ];
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/bin/emissary-cli \
+      --add-rpath ${
+        lib.makeLibraryPath [
+          libxkbcommon
+          wayland
+          libGL
+        ]
+      }
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
