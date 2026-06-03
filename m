From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa: fix timeout on Darwin
Date: Wed, 03 Jun 2026 11:15:26 +0000
Message-ID: <527517.patch.668a3af6913e@nixpkgs.nixlore.dev>
In-Reply-To: <527517@nixpkgs.nixlore.dev>
References: <527517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527517/commits/668a3af6913e3af5394d0c883043da28adae7602
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a8778fc470dd5ad5292cb4fcd4faf425abab3af4)
---
 pkgs/development/libraries/mesa/darwin.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index fb64f9e70d60..4487094b5ac0 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -59,6 +59,17 @@ stdenv.mkDerivation {
     ./opencl.patch
   ];
 
+  postPatch = ''
+    # Darwin only installs `swrast_dri.so`. It is symlinked to `libdril_dri.dylib`, but the script never terminates
+    # checking for `swrast_dri.dylib`, which isn’t what will be created.
+    substituteInPlace bin/install_megadrivers.py \
+      --replace-fail "            while ext != '.' + args.libname_suffix" "            while ext != '.so'"
+
+    # Use `st_mtimespec` on Darwin instead of `st_mtim`.
+    substituteInPlace src/gallium/drivers/llvmpipe/lp_context.c \
+      --replace-fail 'st_mtim.' 'st_mtimespec.'
+  '';
+
   outputs = [
     "out"
     "dev"
