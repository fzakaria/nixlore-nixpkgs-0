From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtkeychain: fix darwin build with -fuse-ld=lld
Date: Thu, 09 Jul 2026 16:53:51 +0000
Message-ID: <540054.patch.2028f310f32a@nixpkgs.nixlore.dev>
In-Reply-To: <540054@nixpkgs.nixlore.dev>
References: <540054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540054/commits/2028f310f32a610fc70a25398a04949cca54ca46
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: pi coding agent with GLM-5.2
---
 pkgs/development/libraries/qtkeychain/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
index 2394adc9d07f..92fe87e9264b 100644
--- a/pkgs/development/libraries/qtkeychain/default.nix
+++ b/pkgs/development/libraries/qtkeychain/default.nix
@@ -7,6 +7,8 @@
   qtbase,
   qttools,
   libsecret,
+  # TODO: Clean up on `staging`
+  llvmPackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -22,13 +24,21 @@ stdenv.mkDerivation rec {
 
   dontWrapQtApps = true;
 
+  # TODO: Clean up on `staging`
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
+  };
+
   cmakeFlags = [
     "-DBUILD_WITH_QT6=${if lib.versions.major qtbase.version == "6" then "ON" else "OFF"}"
     "-DQT_TRANSLATIONS_DIR=share/qt/translations"
   ];
 
-  nativeBuildInputs = [ cmake ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ] # for finding libsecret
-  ;
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ] # for finding libsecret
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.lld ]; # TODO: Clean up on `staging`
 
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libsecret ] ++ [
     qtbase
