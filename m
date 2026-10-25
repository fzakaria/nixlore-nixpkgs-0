From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unified-memory-framework: fix IPC tests failing with exec format error
Date: Sun, 25 Oct 2026 17:20:46 +0000
Message-ID: <578908.patch.9512695b328c@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908/commits/9512695b328cbc23e20e10474c1b859a8474521c
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IPC test scripts put `#!/bin/bash` after the license header, so ctest
cannot execute them and five tests fail as BAD_COMMAND (Hydra build
350308360). Apply the upstream fix that moves the shebangs to the top and
patch them for the sandbox.
---
 .../un/unified-memory-framework/package.nix       | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
index b1ac7501e56c..3acaa9a1508b 100644
--- a/pkgs/by-name/un/unified-memory-framework/package.nix
+++ b/pkgs/by-name/un/unified-memory-framework/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   cmake,
   ninja,
@@ -66,6 +67,17 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  patches = [
+    # The IPC test scripts put `#!/bin/bash` after the license header, so
+    # ctest cannot execute them (exec format error).
+    # https://github.com/oneapi-src/unified-memory-framework/pull/1618
+    (fetchpatch {
+      name = "move-shebangs-to-the-top.patch";
+      url = "https://github.com/oneapi-src/unified-memory-framework/commit/3ab0bc195f72060555f154475ec3abe01d2ba742.patch";
+      hash = "sha256-0+dgOFNmGrxXPWxtsc1mvzj0V8+eJhH2HkGooDcNdhs=";
+    })
+  ];
+
   postPatch = ''
     # The CMake tries to find out the version via git.
     # Since we're not in a clone, git describe won't work.
@@ -84,6 +96,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         'set(UMF_LIBS umf_utils umf_ba umf_coarse $<BUILD_INTERFACE:''${UMF_HWLOC_NAME}>)' \
         'set(UMF_LIBS umf_utils umf_ba umf_coarse ''${UMF_HWLOC_NAME})'
+
+    # ctest runs the IPC test scripts directly
+    patchShebangs --build test
   '';
 
   # If included, jemalloc needs to be vendored, as they don't support using a pre-built version
