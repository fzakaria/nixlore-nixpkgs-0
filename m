From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primp: mark as broken (requires outdated and unsecure version of boringssl)
Date: Sun, 05 Oct 2025 21:04:50 +0000
Message-ID: <448952.patch.1de042b5ff5c@nixpkgs.nixlore.dev>
In-Reply-To: <448952@nixpkgs.nixlore.dev>
References: <448952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448952/commits/1de042b5ff5c41666f6223057cb009c1ff9e2e71
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/0x676e67/boring2/issues/90
---
 .../python-modules/primp/default.nix          | 75 ++-----------------
 1 file changed, 8 insertions(+), 67 deletions(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index 4dee6ca54c99..c7652940fc07 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -5,77 +5,18 @@
   fetchFromGitHub,
   rustPlatform,
   pytest,
-  runCommand,
-  boringssl,
-  libiconv,
   gcc-unwrapped,
   python,
-  fetchpatch,
+  boringssl,
+  runCommand,
 }:
 
 let
-  boringsslPatched = boringssl.overrideAttrs (oa: {
-    # boringssl source obtained from https://github.com/0x676e67/boring2/tree/1a0f1cd24e728aac100df68027c820f858199224/boring-sys/deps
-    src = fetchFromGitHub {
-      owner = "google";
-      repo = "boringssl";
-      rev = "44b3df6f03d85c901767250329c571db405122d5";
-      hash = "sha256-REELo7X9aFy2OHjubYLO1UQXLTgekD4QFd2vyFthIrg=";
-    };
-    modRoot = "./src";
-    patches = [
-      # A patch required to build boringssl compatible with `boring-sys2`.
-      # See https://github.com/0x676e67/boring2/blob/refs/tags/v4.15.11/boring-sys/build/main.rs#L486-L489
-      (fetchpatch {
-        name = "boringssl-44b3df6f03d85c901767250329c571db405122d5.patch";
-        url = "https://raw.githubusercontent.com/0x676e67/boring2/refs/tags/v4.15.11/boring-sys/patches/boringssl-44b3df6f03d85c901767250329c571db405122d5.patch";
-        hash = "sha256-JRRATcCXo0HBQTzgCAuLpxC3NEGrTw1cEmC0VHOgO2M=";
-      })
-    ];
-
-    # Remove bazel specific build file to make way for build directory
-    # This is a problem on Darwin because of case-insensitive filesystem
-    preBuild =
-      (lib.optionalString stdenv.hostPlatform.isDarwin ''
-        rm ../BUILD
-      '')
-      + oa.preBuild;
-
-    env.NIX_CFLAGS_COMPILE =
-      oa.env.NIX_CFLAGS_COMPILE
-      + " "
-      + toString (
-        lib.optionals stdenv.cc.isClang [
-          "-Wno-error=reorder-ctor"
-        ]
-        ++ lib.optionals stdenv.cc.isGNU [
-          "-Wno-error=reorder"
-          "-Wno-error=ignored-attributes"
-        ]
-      );
-
-    vendorHash = "sha256-06MkjXl0DKFzIH/H+uT9kXsQdPq7qdZh2dlLW/YhJuk=";
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $bin/bin $dev $out/lib
-
-      install -Dm755 tool/bssl -t $bin/bin
-      install -Dm644 ssl/libssl.a -t $out/lib
-      install -Dm644 crypto/libcrypto.a -t $out/lib
-      install -Dm644 decrepit/libdecrepit.a -t $out/lib
-
-      cp -r ../include $dev
-
-      runHook postInstall
-    '';
-  });
   # boring-sys expects the static libraries in build/ instead of lib/
   boringssl-wrapper = runCommand "boringssl-wrapper" { } ''
     mkdir $out
-    ln -s ${boringsslPatched.out}/lib $out/build
-    ln -s ${boringsslPatched.dev}/include $out/include
+    ln -s ${boringssl.out}/lib $out/build
+    ln -s ${boringssl.dev}/include $out/include
   '';
 in
 buildPythonPackage rec {
@@ -106,10 +47,6 @@ buildPythonPackage rec {
     patchelf --add-rpath ${lib.getLib gcc-unwrapped.lib} --add-needed libstdc++.so.6 $out/${python.sitePackages}/primp/primp.abi3.so
   '';
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ];
-
   env.BORING_BSSL_PATH = boringssl-wrapper;
   env.BORING_BSSL_ASSUME_PATCHED = true;
 
@@ -128,5 +65,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/deedy5/primp";
     license = lib.licenses.mit;
     maintainers = [ ];
+    # The boring-ssl crate requires a specifically patched 2yo version version of boringssl (unsecure)
+    # Upstream does not seem to have any update plan for this dependency
+    # https://github.com/0x676e67/boring2/issues/90
+    # broken = true;
   };
 }
