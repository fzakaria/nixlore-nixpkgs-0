From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.datadog_trace: 1.26.2 -> 1.27.2
Date: Mon, 16 Nov 2026 19:14:45 +0000
Message-ID: <589127.patch.5da22e5d1753@nixpkgs.nixlore.dev>
In-Reply-To: <589127@nixpkgs.nixlore.dev>
References: <589127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589127/commits/5da22e5d1753854be62d78d79e9b3889b9b82550
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link against packaged libddwaf and provide LLVM tools for AppSec archive
isolation.

Assisted-by: Codex (GPT-6)
---
 .../php-packages/datadog_trace/default.nix    | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index 79e9e9c54703..d6c5adf8eeaa 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -4,7 +4,6 @@
   stdenv,
   buildPecl,
   cargo,
-  cmake,
   rustc,
   fetchFromGitHub,
   rustPlatform,
@@ -12,36 +11,44 @@
   pcre2,
   valgrind,
   libiconv,
+  libddwaf,
+  llvmPackages,
   pkg-config,
   zstd,
 }:
 
 buildPecl rec {
   pname = "ddtrace";
-  version = "1.26.2";
+  version = "1.27.2";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-trace-php";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-35Pb68wFg/HwuN3qrxRFo/rN9rOdnx30vUScWPQGQ5s=";
+    hash = "sha256-g3aqntLmvO6H1UH81zKsFV+a8TT0rcXZjRCm5aAQ4WM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-IcyygiMLiaKkb+4W+YtTQuRrunego6KtbISw5u1egoI=";
+    hash = "sha256-hOICGQJshjW90c9Vv5kVDocD7Itlqk4dQcJGTCGOuW0=";
   };
 
-  env.NIX_CFLAGS_COMPILE = "-O2";
-
-  configureFlags = [ "--enable-ddtrace-libddwaf-source" ];
+  env = {
+    NIX_CFLAGS_COMPILE = "-O2";
+    LIBDDWAF_PREFIX = libddwaf;
+    DDTRACE_SHARED_LIBADD = "-lddwaf";
+  };
 
-  dontUseCmakeConfigure = true;
+  # Use the packaged shared library instead of building or downloading libddwaf.
+  postPatch = ''
+    substituteInPlace appsec/helper-rust/Cargo.toml \
+      --replace-fail 'features = ["ring"]' 'features = ["ring", "dynamic-link"]'
+  '';
 
   nativeBuildInputs = [
     cargo
-    cmake
+    llvmPackages.llvm
     pkg-config
     rustc
     rustPlatform.bindgenHook
@@ -50,6 +57,7 @@ buildPecl rec {
 
   buildInputs = [
     curl
+    libddwaf
     pcre2
     zstd
   ]
