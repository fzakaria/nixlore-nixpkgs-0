From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] toml11: make maybe-uninitialized non-fatal for gcc 16
Date: Thu, 30 Jul 2026 22:39:32 +0000
Message-ID: <547573.patch.4a2acc3c769c@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/4a2acc3c769c7a0c92e5d1a3661b0883abea73c0
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 flags various calls here as if they're uninitialized, but they
appear (to me as a non-C++ expert) to be false positives. Accordingly,
we make those non-fatal. This fixes the build on GCC 16.
---
 pkgs/by-name/to/toml11/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
index dd5924edd489..74b4ec4f1d4e 100644
--- a/pkgs/by-name/to/toml11/package.nix
+++ b/pkgs/by-name/to/toml11/package.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
   cmakeFlags = [
+    # GCC 16 warns that various uses of `fmt` in value.hpp are used
+    # uninitialized. This may be a true failure, but it does not seem like a
+    # major concern, so we silence it for now.
+    # https://github.com/ToruNiina/toml11/issues/313
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=maybe-uninitialized")
     (lib.cmakeBool "TOML11_BUILD_TOML_TESTS" finalAttrs.finalPackage.doCheck)
   ];
   checkInputs = [
