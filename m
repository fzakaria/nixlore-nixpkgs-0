From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] isa-l: silence pointer warnings to fix build with Clang 23
Date: Tue, 24 Nov 2026 15:12:26 +0000
Message-ID: <592616.patch.fcbbd34ac992@nixpkgs.nixlore.dev>
In-Reply-To: <592616@nixpkgs.nixlore.dev>
References: <592616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592616/commits/fcbbd34ac99289d07107ed214044f7a93359809f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isa-l/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index be9d5d03b2ab..cc2d194b7cf5 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -56,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/NixOS/nixpkgs/issues/144170
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+
+    # Silence incompatible pointer types error when building with Clang 23.
+    (lib.cmakeFeature "CMAKE_C_FLAGS" "-Wno-error=incompatible-pointer-types")
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Silence `ld: warning: arm64 function not 4-byte aligned` warnings on Darwin.
     (lib.cmakeFeature "CMAKE_LINKER_TYPE" "LLD")
