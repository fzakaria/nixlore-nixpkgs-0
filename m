From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-oneapi-toolkit: use ocl-icd as the OpenCL loader
Date: Mon, 28 Sep 2026 11:03:09 +0000
Message-ID: <567831.patch.93ccc9466daf@nixpkgs.nixlore.dev>
In-Reply-To: <567831@nixpkgs.nixlore.dev>
References: <567831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567831/commits/93ccc9466dafa4ec36160821a6c0b927815df689
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled loader only reads /etc/OpenCL/vendors, so OpenCL devices
were not found on NixOS without OCL_ICD_VENDORS.

Assisted-by: Claude Code with Opus 5.5 medium (Anthropic)
---
 pkgs/by-name/in/intel-oneapi-toolkit/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index 1d75f25e20fa..ecf6b22fbce9 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -51,6 +51,7 @@
   sqlite,
   libffi,
   bash,
+  ocl-icd,
   # The list of components to install;
   # Either [ "all" ], [ "default" ], or a custom list of components.
   # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
@@ -288,6 +289,13 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf "$out"/logs
     rm -rf "$out"/.toolkit_linking_tool
 
+    # The bundled OpenCL loader reads /etc/OpenCL/vendors; point it to ocl-icd,
+    # which reads /run/opengl-driver/etc/OpenCL/vendors where NixOS puts the
+    # drivers. Keep the file names: libomptarget dlopens libOpenCL.so.
+    for f in "$out"/compiler/*/lib/libOpenCL.so*; do
+      [[ ! -e $f ]] || ln -sf "${lib.getLib ocl-icd}/lib/''${f##*/}" "$f"
+    done
+
     ln -s "$out/$versionYear.$versionMajor"/{lib,etc,bin,share,opt,include} "$out"
 
     runHook postInstall
