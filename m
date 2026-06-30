From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] python3Packages.uv-build: fix forced system deps
Date: Tue, 30 Jun 2026 15:52:24 +0000
Message-ID: <537108.patch.7edec0360f61@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108/commits/7edec0360f61c784ed7e596f6ee74ccb2c94e837
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uv-build/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
index ef304a61afe8..a635a9efc301 100644
--- a/pkgs/development/python-modules/uv-build/default.nix
+++ b/pkgs/development/python-modules/uv-build/default.nix
@@ -7,6 +7,8 @@
   buildPythonPackage,
   rustPlatform,
   callPackage,
+  pkg-config,
+  pkgsHostTarget,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,6 +36,11 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    pkgsHostTarget.zstd
   ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
