From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nvidia-modprobe: add versionCheckHook
Date: Wed, 11 Nov 2026 15:44:13 +0000
Message-ID: <586777.patch.f4b5577eedc0@nixpkgs.nixlore.dev>
In-Reply-To: <586777@nixpkgs.nixlore.dev>
References: <586777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586777/commits/f4b5577eedc0bb5bdd0e6481594aba45db727c2b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-modprobe/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/nv/nvidia-modprobe/package.nix b/pkgs/by-name/nv/nvidia-modprobe/package.nix
index bab8ea823b8f..e7b9bd2cc1bb 100644
--- a/pkgs/by-name/nv/nvidia-modprobe/package.nix
+++ b/pkgs/by-name/nv/nvidia-modprobe/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   gnum4,
+  versionCheckHook,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nvidia-modprobe";
@@ -34,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
     gnum4
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "Load the NVIDIA kernel module and create NVIDIA character device files";
     homepage = "https://github.com/NVIDIA/nvidia-modprobe";
