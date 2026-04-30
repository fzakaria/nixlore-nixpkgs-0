From: "Ushitora Anqou" <ushitora@anqou.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minikube: set libvirt to LD_LIBRARY_PATH to avoid 'Failed to open libvirt.so.0' error
Date: Thu, 30 Apr 2026 12:54:11 +0000
Message-ID: <515059.patch.20806e022623@nixpkgs.nixlore.dev>
In-Reply-To: <515059@nixpkgs.nixlore.dev>
References: <515059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515059/commits/20806e0226232e580beae3078efbc8dec01a2723
X-GitHub-Login: ushitora-anqou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `minikube start --driver=kvm2` fails with the following
message:

  Exiting due to GUEST_PROVISION: error provisioning guest: Failed to start host: recreate: creating host: create: creating: creating network: failed opening libvirt connection: failed connecting to libvirt socket: virError(Code=1, Domain=0, Message='Failed to open libvirt.so.0')

This commit fixes this problem by adding libvirt to LD_LIBRARY_PATH.
---
 pkgs/by-name/mi/minikube/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 9fc1a2e0a432..f1f2064bea3d 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -71,7 +71,10 @@ buildGoModule (finalAttrs: {
 
     installBin out/minikube
 
-    wrapProgram $out/bin/minikube --set MINIKUBE_WANTUPDATENOTIFICATION false
+    wrapProgram $out/bin/minikube --set MINIKUBE_WANTUPDATENOTIFICATION false \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath (lib.optionals stdenv.hostPlatform.isLinux [ libvirt ])
+      }
     ln -sv $out/bin/minikube $out/bin/kubectl
 
     for shell in bash zsh fish; do
