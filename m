From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linuxPackages.nvidiaPackages.dc_5{3,7}5.fabricmanager: use versionCheckHook
Date: Mon, 02 Mar 2026 15:00:45 +0000
Message-ID: <495862.patch.e11b385250fc@nixpkgs.nixlore.dev>
In-Reply-To: <495862@nixpkgs.nixlore.dev>
References: <495862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495862/commits/e11b385250fc6ef2bff9f009b70a176731deda5a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Darcy Owens <owens.darcy67@gmail.com>
---
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index d6ba2b7c38da..f81a304ba152 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -7,6 +7,7 @@ nvidia_x11: sha256:
   patchelf,
   zlib,
   glibc,
+  versionCheckHook,
 }:
 
 let
@@ -63,6 +64,12 @@ stdenv.mkDerivation rec {
 
     runHook postCheck
   '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   # Default stdenv fixup shrinkings cause undefined symbols when trying to run
   # meta.mainProgram
   dontFixup = true;
