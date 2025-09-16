From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] mautrix-signal: drop olm
Date: Tue, 16 Sep 2025 17:40:22 +0000
Message-ID: <443522.patch.7a6bad6461f2@nixpkgs.nixlore.dev>
In-Reply-To: <443522@nixpkgs.nixlore.dev>
References: <443522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443522/commits/7a6bad6461f25802f6aca85738434e832ba06b89
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-signal/package.nix | 33 +++++++---------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index c9075fdefe4c..0161297467f5 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -3,16 +3,9 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  olm,
   libsignal-ffi,
   zlib,
   versionCheckHook,
-  # This option enables the use of an experimental pure-Go implementation of
-  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
-  # is not recommended by the mautrix developers, but they are interested in
-  # people trying it out in non-production-critical environments and reporting
-  # any issues they run into.
-  withGoolm ? false,
 }:
 
 let
@@ -30,19 +23,17 @@ buildGoModule rec {
     hash = "sha256-Bz4jBI/lLhCxZW7JmaX6dlVwbB3dLXn5v/8gMKcFKSE=";
   };
 
-  buildInputs =
-    (lib.optional (!withGoolm) olm)
-    ++ (lib.optional withGoolm stdenv.cc.cc.lib)
-    ++ [
-      # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
-      # see https://github.com/mautrix/signal/issues/401
-      libsignal-ffi
-      zlib
-    ];
+  buildInputs = [
+    stdenv.cc.cc.lib
+    # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
+    # see https://github.com/mautrix/signal/issues/401
+    libsignal-ffi
+    zlib
+  ];
 
-  tags = lib.optional withGoolm "goolm";
+  tags = "goolm";
 
-  CGO_LDFLAGS = lib.optional withGoolm [ cppStdLib ];
+  CGO_LDFLAGS = cppStdLib;
 
   vendorHash = "sha256-Sur29i5ih7xK85maVAaq9cwWJVGtwS7hPOxQI4YduNI=";
 
@@ -55,11 +46,7 @@ buildGoModule rec {
   preCheck = ''
     # Needed by the tests to be able to find libstdc++
     export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
-  ''
-  + (lib.optionalString (!withGoolm) ''
-    # When using libolm, the tests need explicit linking to libstdc++
-    export CGO_LDFLAGS="${cppStdLib}"
-  '');
+  '';
 
   postCheck = ''
     unset LD_LIBRARY_PATH
