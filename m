From: "Daniel Schaefer" <dhs@frame.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-tool: Optionally build with NVIDIA support
Date: Wed, 21 Jan 2026 16:27:10 +0000
Message-ID: <482341.patch.7037ff775ede@nixpkgs.nixlore.dev>
In-Reply-To: <482341@nixpkgs.nixlore.dev>
References: <482341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482341/commits/7037ff775ede3c69c59e43daab321192a0dbc235
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New feature in version 0.5.0

Signed-off-by: Daniel Schaefer <dhs@frame.work>
---
 pkgs/by-name/fr/framework-tool/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
index fec50684f259..f0108c9f8301 100644
--- a/pkgs/by-name/fr/framework-tool/package.nix
+++ b/pkgs/by-name/fr/framework-tool/package.nix
@@ -1,9 +1,12 @@
 {
+  config,
   lib,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
   udev,
+  autoAddDriverRunpath,
+  enableNVML ? config.cudaSupport,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,9 +22,23 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-W+k/PAcdwl9mvajB9D4SUH4o5VqpeD/BnK6ZEJzPpmI=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ (lib.optionals enableNVML [
+    autoAddDriverRunpath
+  ]);
+
+  buildFeatures = lib.optionals enableNVML [
+    "nvidia"
+  ];
+
   buildInputs = [ udev ];
 
+  postFixup = lib.optionalString enableNVML ''
+    patchelf --add-needed libnvidia-ml.so "$out/bin/framework_tool"
+  '';
+
   meta = {
     description = "Swiss army knife for Framework laptops";
     homepage = "https://github.com/FrameworkComputer/framework-system";
