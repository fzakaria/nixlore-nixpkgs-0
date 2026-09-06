From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opencolorio: fix tests with yaml-cpp 0.9.0
Date: Sun, 06 Sep 2026 16:10:26 +0000
Message-ID: <560590.patch.9a700d1043fb@nixpkgs.nixlore.dev>
In-Reply-To: <560590@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590/commits/9a700d1043fbb5f5f9e90cf0748a79f4a166e3fa
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some of the tests produce invalid yaml, which is rejected by yaml-cpp
0.9.0. accordingly, we replace it with some of the correct syntax for
a multiline array.

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/op/opencolorio/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencolorio/package.nix b/pkgs/by-name/op/opencolorio/package.nix
index a18f3a0f3843..2d745ca4cdba 100644
--- a/pkgs/by-name/op/opencolorio/package.nix
+++ b/pkgs/by-name/op/opencolorio/package.nix
@@ -32,7 +32,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-b4tdQ9VH9M7hAD5Uuxu4QKwwpaVwroj/Bvg+Zsy0M1M=";
   };
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  # This test produces an invalid multi-line array in YAML, which is rejected
+  # by yaml-cpp 0.9.0.
+  # https://github.com/AcademySoftwareFoundation/OpenColorIO/issues/2340
+  postPatch = ''
+    substituteInPlace tests/cpu/Config_tests.cpp --replace-fail \
+      'inactive_colorspaces: [cs1\t\n   \n,   \ncs2]\n' \
+      'inactive_colorspaces: [cs1\t\n   \n  ,   \n  cs2]\n'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # these tests don't like being run headless on darwin. no builtin
     # way of skipping tests so this is what we're reduced to.
     substituteInPlace tests/cpu/Config_tests.cpp \
