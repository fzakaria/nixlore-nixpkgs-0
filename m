From: "Simon Engmann" <simon.engmann@sovity.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wireshark: set Darwin minimum SDK version to 12.0
Date: Fri, 07 Nov 2025 09:54:32 +0000
Message-ID: <459419.patch.b7a6c33d1afe@nixpkgs.nixlore.dev>
In-Reply-To: <459419@nixpkgs.nixlore.dev>
References: <459419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459419/commits/b7a6c33d1afe332de0c6735de52db5aa0ef0bb48
X-GitHub-Login: sybereal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by Qt 6. CMake will error without this.
---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index 1d74c153494f..aafea4cae0e4 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -9,6 +9,7 @@
   buildPackages,
   c-ares,
   cmake,
+  darwinMinVersionHook,
   fixDarwinDylibNames,
   flex,
   gettext,
@@ -147,6 +148,8 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     gmp
+    # Required by Qt 6
+    (darwinMinVersionHook "12.0")
   ];
 
   strictDeps = true;
