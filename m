From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: add wasm runtimes support
Date: Sat, 12 Sep 2026 21:14:21 +0000
Message-ID: <562695.patch.b609e0d63998@nixpkgs.nixlore.dev>
In-Reply-To: <562695@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695/commits/b609e0d639982874a50f471c797c31b8a1786521
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crun/package.nix | 63 ++++++++++++++++++++++++++++++--
 1 file changed, 59 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index dbe2a4b97914..e578a68c8e94 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -15,11 +15,23 @@
   nixosTests,
   criu,
   versionCheckHook,
+  wamr,
+  wasmedge,
+  wasmer,
+  wasmtime,
   withLibkrun ? lib.meta.availableOn stdenv.hostPlatform libkrun,
   withLibkrunSEV ? false,
+  withWamr ? false,
+  withWasmedge ? false,
+  withWasmer ? false,
+  withWasmtime ? false,
 }:
 
 let
+  wamrShared = wamr.overrideAttrs (old: {
+    cmakeFlags = (old.cmakeFlags or [ ]) ++ [ "-DBUILD_SHARED_LIBS=ON" ];
+  });
+
   # these tests require additional permissions
   disabledTests = [
     "test_capabilities.py"
@@ -80,17 +92,44 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withLibkrunSEV [
     libkrun-sev
+  ]
+  ++ lib.optionals withWasmtime [
+    wasmtime.dev
+    wasmtime.lib
+  ]
+  ++ lib.optionals withWasmedge [
+    wasmedge
+  ]
+  ++ lib.optionals withWamr [
+    wamrShared
+  ]
+  ++ lib.optionals withWasmer [
+    wasmer
   ];
 
-  configureFlags = lib.optionals withLibkrun [
-    "--with-libkrun"
-  ];
+  configureFlags =
+    lib.optionals withLibkrun [
+      "--with-libkrun"
+    ]
+    ++ lib.optionals withWamr [
+      "--with-wamr"
+    ]
+    ++ lib.optionals withWasmedge [
+      "--with-wasmedge"
+    ]
+    ++ lib.optionals withWasmer [
+      "--with-wasmer"
+    ]
+    ++ lib.optionals withWasmtime [
+      "--with-wasmtime"
+    ];
 
   enableParallelBuilding = true;
   strictDeps = true;
 
   env = {
-    NIX_LDFLAGS = "-lcriu";
+    # wamr.c calls two functions directly instead of via dlsym (upstream bug)
+    NIX_LDFLAGS = "-lcriu" + lib.optionalString withWamr " -liwasm";
   };
 
   # we need this before autoreconfHook does its thing in order to initialize
@@ -110,6 +149,22 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString withLibkrunSEV ''
     substituteInPlace src/libcrun/handlers/krun.c \
       --replace-fail '"libkrun-sev.so.1"' '"${libkrun-sev}/lib/libkrun-sev.so.1"'
+  ''
+  + lib.optionalString withWamr ''
+    substituteInPlace src/libcrun/handlers/wamr.c \
+      --replace-fail '"libiwasm.so"' '"${wamrShared}/lib/libiwasm.so"'
+  ''
+  + lib.optionalString withWasmedge ''
+    substituteInPlace src/libcrun/handlers/wasmedge.c \
+      --replace-fail '"libwasmedge.so.0"' '"${wasmedge}/lib/libwasmedge.so.0"'
+  ''
+  + lib.optionalString withWasmer ''
+    substituteInPlace src/libcrun/handlers/wasmer.c \
+      --replace-fail '"libwasmer.so"' '"${wasmer}/lib/libwasmer.so"'
+  ''
+  + lib.optionalString withWasmtime ''
+    substituteInPlace src/libcrun/handlers/wasmtime.c \
+      --replace-fail '"libwasmtime.so"' '"${wasmtime.lib}/lib/libwasmtime.so"'
   '';
 
   doCheck = true;
