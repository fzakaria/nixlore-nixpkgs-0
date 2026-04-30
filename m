From: "Ushitora Anqou" <ushitora@anqou.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minikube: set libvirt to PATH to avoid PROVIDER_KVM2_NOT_FOUND error
Date: Thu, 30 Apr 2026 12:54:12 +0000
Message-ID: <515059.patch.c43f9cfcf941@nixpkgs.nixlore.dev>
In-Reply-To: <515059@nixpkgs.nixlore.dev>
References: <515059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515059/commits/c43f9cfcf9414cb21c33e54d6a571fe71b7f5231
X-GitHub-Login: ushitora-anqou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`minikube start --driver=kvm2` requires `virsh` command. Without it, the
following error is incurred:

  Exiting due to PROVIDER_KVM2_NOT_FOUND: The 'kvm2' provider was not
  found: exec: "virsh": executable file not found in $PATH

This commit adds libvirt to PATH to avoid this error.
---
 pkgs/by-name/mi/minikube/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index f1f2064bea3d..1594840e771a 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -72,6 +72,7 @@ buildGoModule (finalAttrs: {
     installBin out/minikube
 
     wrapProgram $out/bin/minikube --set MINIKUBE_WANTUPDATENOTIFICATION false \
+      --prefix PATH : ${lib.makeBinPath (lib.optionals stdenv.hostPlatform.isLinux [ libvirt ])} \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath (lib.optionals stdenv.hostPlatform.isLinux [ libvirt ])
       }
