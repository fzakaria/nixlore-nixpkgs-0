From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] isa-l: silence linker warnings on Darwin
Date: Tue, 24 Nov 2026 15:12:25 +0000
Message-ID: <592616.patch.bf9daf7f2933@nixpkgs.nixlore.dev>
In-Reply-To: <592616@nixpkgs.nixlore.dev>
References: <592616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592616/commits/bf9daf7f2933a5e2570c3c0a320f117e46edc89a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isa-l/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index b089ee2ac1ba..be9d5d03b2ab 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -5,6 +5,7 @@
 
   # nativeBuildInputs
   cmake,
+  lld,
   nasm,
 
   # buildInputs
@@ -37,7 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     nasm
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ lld ];
 
   buildInputs = [
     zlib
@@ -54,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/NixOS/nixpkgs/issues/144170
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Silence `ld: warning: arm64 function not 4-byte aligned` warnings on Darwin.
+    (lib.cmakeFeature "CMAKE_LINKER_TYPE" "LLD")
   ];
 
   nativeInstallCheckInputs = [
