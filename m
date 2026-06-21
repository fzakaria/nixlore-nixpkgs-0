From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] rusty-v8: provide default set of major versions
Date: Sun, 21 Jun 2026 14:24:43 +0000
Message-ID: <533935.patch.1010b9a81bfa@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935/commits/1010b9a81bfa3ecd1d05656a091f008ab5f7e940
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates rusty-v8 to the latest minor version of each required major
version, and adapts dependent packages to use them.
This limits the number of rusty-v8 versions to one for each required
major version.

Assisted-by: opencode + deepseek-v4-flash
---
 pkgs/build-support/build-rusty-v8/default.nix |  2 ++
 pkgs/by-name/br/brioche/package.nix           | 14 ++------------
 pkgs/by-name/co/codex-acp/package.nix         | 14 ++------------
 pkgs/by-name/co/codex/package.nix             | 14 ++------------
 pkgs/by-name/de/deno/package.nix              | 14 ++------------
 pkgs/by-name/go/goose-cli/package.nix         | 14 ++------------
 pkgs/by-name/ru/rusty-v8_145/package.nix      | 16 ++++++++++++++++
 pkgs/by-name/ru/rusty-v8_146/package.nix      | 16 ++++++++++++++++
 pkgs/by-name/ru/rusty-v8_149/package.nix      | 16 ++++++++++++++++
 pkgs/by-name/sp/spacetimedb/package.nix       | 14 ++------------
 10 files changed, 62 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/ru/rusty-v8_145/package.nix
 create mode 100644 pkgs/by-name/ru/rusty-v8_146/package.nix
 create mode 100644 pkgs/by-name/ru/rusty-v8_149/package.nix

diff --git a/pkgs/build-support/build-rusty-v8/default.nix b/pkgs/build-support/build-rusty-v8/default.nix
index 1659b799e7db..51a897908dad 100644
--- a/pkgs/build-support/build-rusty-v8/default.nix
+++ b/pkgs/build-support/build-rusty-v8/default.nix
@@ -113,6 +113,8 @@ let
 
     inherit src cargoHash;
 
+    __structuredAttrs = true;
+
     nativeBuildInputs = [
       llvmPackages.clang
       python3
diff --git a/pkgs/by-name/br/brioche/package.nix b/pkgs/by-name/br/brioche/package.nix
index fb07a4cb1a02..25d96bdf76a4 100644
--- a/pkgs/by-name/br/brioche/package.nix
+++ b/pkgs/by-name/br/brioche/package.nix
@@ -3,24 +3,14 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  buildRustyV8,
+  rusty-v8_146,
   openssl,
   tzdata,
   versionCheckHook,
 }:
 
 let
-  librusty_v8 = buildRustyV8 rec {
-    version = "146.9.0";
-    src = fetchFromGitHub {
-      owner = "denoland";
-      repo = "rusty_v8";
-      tag = "v${version}";
-      fetchSubmodules = true;
-      hash = "sha256-7nmt+gQDwJS+Xz4yfbBAPlEn7gx+sxIPyTyy5BPF2tQ=";
-    };
-    cargoHash = "sha256-iqJ9xLHXsMgJu2HzIlA8/GrI9Q7bUg2NsuA/8hsNkQk=";
-  };
+  librusty_v8 = rusty-v8_146;
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index 3bc6e9fa2f8a..cf4b40d7210b 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -7,20 +7,10 @@
   openssl,
   libcap,
   bubblewrap,
-  buildRustyV8,
+  rusty-v8_146,
 }:
 let
-  librusty_v8 = buildRustyV8 rec {
-    version = "146.4.0";
-    src = fetchFromGitHub {
-      owner = "denoland";
-      repo = "rusty_v8";
-      tag = "v${version}";
-      fetchSubmodules = true;
-      hash = "sha256-ABlfRtfkxyOCs8dpsSBx3UMYYRz9rUAb7N6CpQgZdMU=";
-    };
-    cargoHash = "sha256-R629/gy46x5pXR9Ig0XCcv42nGHhq0e+n/QaNDCAvXs=";
-  };
+  librusty_v8 = rusty-v8_146;
   # codex-acp 0.13.0 pins openai/codex rust-v0.128.0 in Cargo.lock.
   codexRev = "e4310be51f617f5e60382038fa9cbf53a2429ca4";
   codexHash = "sha256-v2W0eslPOPHxHX76+bnkE/f4y+MnQuopeOoAC5X16TA=";
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 4adff970794c..2c8cf3d8eb9a 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -10,7 +10,7 @@
   gitMinimal,
   libcap,
   libclang,
-  buildRustyV8,
+  rusty-v8_146,
   livekit-libwebrtc,
   lld,
   makeBinaryWrapper,
@@ -22,17 +22,7 @@
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
 let
-  librusty_v8 = buildRustyV8 rec {
-    version = "146.4.0";
-    src = fetchFromGitHub {
-      owner = "denoland";
-      repo = "rusty_v8";
-      tag = "v${version}";
-      fetchSubmodules = true;
-      hash = "sha256-ABlfRtfkxyOCs8dpsSBx3UMYYRz9rUAb7N6CpQgZdMU=";
-    };
-    cargoHash = "sha256-R629/gy46x5pXR9Ig0XCcv42nGHhq0e+n/QaNDCAvXs=";
-  };
+  librusty_v8 = rusty-v8_146;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 3371bfd2a1d3..fce181212a5f 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -9,7 +9,7 @@
   installShellFiles,
   makeBinaryWrapper,
   versionCheckHook,
-  buildRustyV8,
+  rusty-v8_149,
   libffi,
   sqlite,
   lld,
@@ -30,17 +30,7 @@
 let
   canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
-  librusty_v8 = buildRustyV8 rec {
-    version = "149.3.0";
-    src = fetchFromGitHub {
-      owner = "denoland";
-      repo = "rusty_v8";
-      tag = "v${version}";
-      fetchSubmodules = true;
-      hash = "sha256-hQfSDpdQBeQrOerXi+fI6mGCXkFH2ro90eWZX7xcwjA=";
-    };
-    cargoHash = "sha256-ROz8f+o/OVNKSm4Hp1z4eCI2pmlNTUpBZ5447uvVXUk=";
-  };
+  librusty_v8 = rusty-v8_149;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deno";
diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index 50c925a367ff..62a5beb4335c 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -15,7 +15,7 @@
   versionCheckHook,
   llvmPackages,
   makeWrapper,
-  buildRustyV8,
+  rusty-v8_145,
 
   # Extension(s) Dependencies
   python3,
@@ -31,17 +31,7 @@
 }:
 
 let
-  librusty_v8 = buildRustyV8 rec {
-    version = "145.0.0";
-    src = fetchFromGitHub {
-      owner = "denoland";
-      repo = "rusty_v8";
-      tag = "v${version}";
-      fetchSubmodules = true;
-      hash = "sha256-uFB5Ao92c4tTTpEli5se8I9fvBrNHrDV3sbxJDokp/M=";
-    };
-    cargoHash = "sha256-YlEn1fUmIELz+80EMM4fc2BWG0y/700SIiNs8GIOtoY=";
-  };
+  librusty_v8 = rusty-v8_145;
   gpt-4o-tokenizer = fetchurl {
     url = "https://huggingface.co/Xenova/gpt-4o/resolve/31376962e96831b948abe05d420160d0793a65a4/tokenizer.json";
     hash = "sha256-Q6OtRhimqTj4wmFBVOoQwxrVOmLVaDrgsOYTNXXO8H4=";
diff --git a/pkgs/by-name/ru/rusty-v8_145/package.nix b/pkgs/by-name/ru/rusty-v8_145/package.nix
new file mode 100644
index 000000000000..aa6de420539d
--- /dev/null
+++ b/pkgs/by-name/ru/rusty-v8_145/package.nix
@@ -0,0 +1,16 @@
+{
+  buildRustyV8,
+  fetchFromGitHub,
+}:
+
+buildRustyV8 rec {
+  version = "145.0.0";
+  src = fetchFromGitHub {
+    owner = "denoland";
+    repo = "rusty_v8";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-uFB5Ao92c4tTTpEli5se8I9fvBrNHrDV3sbxJDokp/M=";
+  };
+  cargoHash = "sha256-YlEn1fUmIELz+80EMM4fc2BWG0y/700SIiNs8GIOtoY=";
+}
diff --git a/pkgs/by-name/ru/rusty-v8_146/package.nix b/pkgs/by-name/ru/rusty-v8_146/package.nix
new file mode 100644
index 000000000000..50c772f71fd4
--- /dev/null
+++ b/pkgs/by-name/ru/rusty-v8_146/package.nix
@@ -0,0 +1,16 @@
+{
+  buildRustyV8,
+  fetchFromGitHub,
+}:
+
+buildRustyV8 rec {
+  version = "146.9.0";
+  src = fetchFromGitHub {
+    owner = "denoland";
+    repo = "rusty_v8";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-7nmt+gQDwJS+Xz4yfbBAPlEn7gx+sxIPyTyy5BPF2tQ=";
+  };
+  cargoHash = "sha256-iqJ9xLHXsMgJu2HzIlA8/GrI9Q7bUg2NsuA/8hsNkQk=";
+}
diff --git a/pkgs/by-name/ru/rusty-v8_149/package.nix b/pkgs/by-name/ru/rusty-v8_149/package.nix
new file mode 100644
index 000000000000..62aead46ad92
--- /dev/null
+++ b/pkgs/by-name/ru/rusty-v8_149/package.nix
@@ -0,0 +1,16 @@
+{
+  buildRustyV8,
+  fetchFromGitHub,
+}:
+
+buildRustyV8 rec {
+  version = "149.4.0";
+  src = fetchFromGitHub {
+    owner = "denoland";
+    repo = "rusty_v8";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-n4dKtki9ov0lWBeLmMDI4Tpk8zQ8YYSf04QW6DTYisY=";
+  };
+  cargoHash = "sha256-bGqg/6sfBaF/JpObgXyP4Mh+4P9zfuzd454m4wjluGw=";
+}
diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 3596ac600be4..27695a861263 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -7,20 +7,10 @@
   perl,
   openssl,
   versionCheckHook,
-  buildRustyV8,
+  rusty-v8_145,
 }:
 let
-  librusty_v8 = buildRustyV8 rec {
-    version = "145.0.0";
-    src = fetchFromGitHub {
-      owner = "denoland";
-      repo = "rusty_v8";
-      tag = "v${version}";
-      fetchSubmodules = true;
-      hash = "sha256-uFB5Ao92c4tTTpEli5se8I9fvBrNHrDV3sbxJDokp/M=";
-    };
-    cargoHash = "sha256-YlEn1fUmIELz+80EMM4fc2BWG0y/700SIiNs8GIOtoY=";
-  };
+  librusty_v8 = rusty-v8_145;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
