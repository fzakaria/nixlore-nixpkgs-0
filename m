From: "Darcy Owens" <owens.darcy67@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fabricmanager: enable the doInstallCheck build phase
Date: Sat, 07 Feb 2026 06:25:18 +0000
Message-ID: <487858.patch.cf14e498eb4b@nixpkgs.nixlore.dev>
In-Reply-To: <487858@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858/commits/cf14e498eb4b1b5992dfbf0fec140c4fb61a62b5
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The doInstallCheck phases makes sure the build actually fails when there are issues with the output binaries.
---
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index a20ed4a516e5..8afa67277f99 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -7,6 +7,7 @@ nvidia_x11: sha256:
   patchelf,
   zlib,
   glibc,
+  versionCheckHook,
 }:
 
 let
@@ -20,6 +21,7 @@ stdenv.mkDerivation rec {
   phases = [
     "unpackPhase"
     "installPhase"
+    "installCheckPhase"
   ];
 
   pname = "fabricmanager";
@@ -31,6 +33,10 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   installPhase = ''
     mkdir -p $out/{bin,share/nvidia-fabricmanager}
     for bin in nv{-fabricmanager,switch-audit};do
