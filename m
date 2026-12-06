From: =?utf-8?q?Andr=C3=A9_Breda?= <1618009+abread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rr-zen_workaround: install module through modules_install
Date: Sun, 06 Dec 2026 05:45:54 +0000
Message-ID: <598213.patch.17acf46a8105@nixpkgs.nixlore.dev>
In-Reply-To: <598213@nixpkgs.nixlore.dev>
References: <598213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598213/commits/17acf46a8105c4be5fb5be478658165ca80ce51f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit c286ed75120f991c05071a08a469ff65f7a8403b)
---
 .../tools/analysis/rr/zen_workaround.nix        | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/analysis/rr/zen_workaround.nix b/pkgs/development/tools/analysis/rr/zen_workaround.nix
index 23cc0f94c3b6..950d35da02e6 100644
--- a/pkgs/development/tools/analysis/rr/zen_workaround.nix
+++ b/pkgs/development/tools/analysis/rr/zen_workaround.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   kernel,
+  kernelModuleMakeFlags,
   rr,
 }:
 
@@ -19,25 +20,17 @@ stdenv.mkDerivation {
   hardeningDisable = [ "pic" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  makeFlags = [
+  makeFlags = kernelModuleMakeFlags ++ [
     "-C${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel"
   ];
   postConfigure = ''
     appendToVar makeFlags "M=$(pwd)"
   '';
   buildFlags = [ "modules" ];
 
-  installPhase =
-    let
-      modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel"; # TODO: longer path?
-    in
-    ''
-      runHook preInstall
-      mkdir -p "${modDestDir}"
-      cp *.ko "${modDestDir}/"
-      find ${modDestDir} -name '*.ko' -exec xz -f '{}' \;
-      runHook postInstall
-    '';
+  installTargets = [ "modules_install" ];
 
   meta = {
     description = "Kernel module supporting the rr debugger on (some) AMD Zen-based CPUs";
