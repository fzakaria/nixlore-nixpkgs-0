From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slint-viewer: add rust-jemalloc-sys
Date: Mon, 09 Nov 2026 13:53:57 +0000
Message-ID: <585480.patch.88d882cd4a12@nixpkgs.nixlore.dev>
In-Reply-To: <585480@nixpkgs.nixlore.dev>
References: <585480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585480/commits/88d882cd4a124accfd75d7c0b34afbbaaf66468d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: https://hydra.nixos.org/build/352537984
```
error: failed to run custom build command for `tikv-jemalloc-sys v0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8`

Caused by:
  process didn't exit successfully: `/build/slint-viewer-1.18.1.tar.gz/target/release/build/tikv-jemalloc-sys-88143682f65c001a/build-script-build` (exit status: 101)
  --- stdout
  TARGET=x86_64-unknown-linux-gnu
  HOST=x86_64-unknown-linux-gnu
  NUM_JOBS=2
  OUT_DIR="/build/slint-viewer-1.18.1.tar.gz/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-9b13db6234b9899d/out"
  BUILD_DIR="/build/slint-viewer-1.18.1.tar.gz/target/x86_64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-9b13db6234b9899d/out/build"
  SRC_DIR="/build/slint-viewer-1.18.1-vendor/source-registry-0/tikv-jemalloc-sys-0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8"
  cargo:rustc-cfg=prefixed
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_JEMALLOC_OVERRIDE
  cargo:rerun-if-env-changed=JEMALLOC_OVERRIDE
  jemalloc override set

  --- stderr
```
---
 pkgs/by-name/sl/slint-viewer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sl/slint-viewer/package.nix b/pkgs/by-name/sl/slint-viewer/package.nix
index b2526f0d3a98..703a19081137 100644
--- a/pkgs/by-name/sl/slint-viewer/package.nix
+++ b/pkgs/by-name/sl/slint-viewer/package.nix
@@ -12,6 +12,7 @@
   libxkbcommon,
   pkg-config,
   qt6,
+  rust-jemalloc-sys,
   wayland,
 
   autoPatchelfHook,
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     qt6.qtsvg
     fontconfig
     libGL
+    rust-jemalloc-sys
   ];
 
   buildFeatures = [ "gettext" ];
