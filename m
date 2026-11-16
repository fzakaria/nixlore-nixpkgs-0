From: "David Strawn" <isomarcte@isomarcte.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustnet: add darwin support
Date: Mon, 16 Nov 2026 14:40:18 +0000
Message-ID: <589051.patch.4932a0dab74c@nixpkgs.nixlore.dev>
In-Reply-To: <589051@nixpkgs.nixlore.dev>
References: <589051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589051/commits/4932a0dab74ce3b61e67bfe01044ba105e9db6e3
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustnet/package.nix | 104 +++++++++++++++-------------
 1 file changed, 57 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/ru/rustnet/package.nix b/pkgs/by-name/ru/rustnet/package.nix
index f12f9ff2cc22..558c9f87ac3d 100644
--- a/pkgs/by-name/ru/rustnet/package.nix
+++ b/pkgs/by-name/ru/rustnet/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
   pkg-config,
   versionCheckHook,
+  darwin,
   elfutils,
   zlib,
   libbpf,
@@ -15,59 +17,67 @@ let
   pname = "rustnet";
   version = "1.6.0";
 in
-rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } {
-  inherit pname version;
-  __structuredAttrs = true;
+rustPlatform.buildRustPackage.override
+  (lib.optionalAttrs stdenv.hostPlatform.isLinux { stdenv = clangStdenv; })
+  {
+    inherit pname version;
+    __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "domcyrus";
-    repo = "rustnet";
-    tag = "v${version}";
-    hash = "sha256-TobP3K5f3eL/lxi+sawt/i0WWbYrLows/JN+EdKdeLo=";
-  };
+    src = fetchFromGitHub {
+      owner = "domcyrus";
+      repo = "rustnet";
+      tag = "v${version}";
+      hash = "sha256-TobP3K5f3eL/lxi+sawt/i0WWbYrLows/JN+EdKdeLo=";
+    };
 
-  cargoHash = "sha256-RURFa1Vep+qa7MP9N/mJZbCJqN1dzqhhTZ6RMSl1BTI=";
+    cargoHash = "sha256-RURFa1Vep+qa7MP9N/mJZbCJqN1dzqhhTZ6RMSl1BTI=";
 
-  nativeBuildInputs = [
-    pkg-config
-    versionCheckHook
-  ];
+    nativeBuildInputs = [
+      pkg-config
+      versionCheckHook
+    ];
 
-  buildInputs = [
-    elfutils
-    libbpf
-    libpcap
-    zlib
-  ];
+    buildInputs = [
+      zlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      elfutils
+      libbpf
+      libpcap
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Apple's libpcap fork, vanilla libpcap lacks the PKTAP symbols
+      darwin.libpcap
+    ];
 
-  # Required for libbpf-sys to build correctly
-  hardeningDisable = [
-    "zerocallusedregs"
-  ];
+    # Required for libbpf-sys to build correctly; eBPF support is Linux-only upstream
+    hardeningDisable = lib.optionals stdenv.hostPlatform.isLinux [
+      "zerocallusedregs"
+    ];
 
-  # Set environment variables for libbpf-sys
-  env = {
-    LIBBPF_SYS_LIBRARY_PATH = "${libbpf}/lib";
-    LIBBPF_SYS_INCLUDE_PATH = "${libbpf}/include";
-  };
+    # Set environment variables for libbpf-sys
+    env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      LIBBPF_SYS_LIBRARY_PATH = "${libbpf}/lib";
+      LIBBPF_SYS_INCLUDE_PATH = "${libbpf}/include";
+    };
 
-  checkFlags = [
-    "--skip=network::platform::linux::interface_stats::tests::test_get_all_stats"
-    "--skip=network::platform::linux::interface_stats::tests::test_list_interfaces"
-  ];
+    checkFlags = lib.optionals stdenv.hostPlatform.isLinux [
+      "--skip=network::platform::linux::interface_stats::tests::test_get_all_stats"
+      "--skip=network::platform::linux::interface_stats::tests::test_list_interfaces"
+    ];
 
-  passthru.updateScript = nix-update-script { };
+    passthru.updateScript = nix-update-script { };
 
-  meta = {
-    description = "High-performance, cross-platform network monitoring terminal UI tool built with Rust";
-    homepage = "https://github.com/domcyrus/rustnet";
-    changelog = "https://github.com/domcyrus/rustnet/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      dvaerum
-      isomarcte
-    ];
-    mainProgram = "rustnet";
-    platforms = lib.platforms.linux;
-  };
-}
+    meta = {
+      description = "High-performance, cross-platform network monitoring terminal UI tool built with Rust";
+      homepage = "https://github.com/domcyrus/rustnet";
+      changelog = "https://github.com/domcyrus/rustnet/releases/tag/v${version}";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        dvaerum
+        isomarcte
+      ];
+      mainProgram = "rustnet";
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    };
+  }
