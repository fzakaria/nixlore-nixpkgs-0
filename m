From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] minikube: Use writableTmpDirAsHomeHook
Date: Sat, 04 Jul 2026 06:28:29 +0000
Message-ID: <538313.patch.ec0eed094c47@nixpkgs.nixlore.dev>
In-Reply-To: <538313@nixpkgs.nixlore.dev>
References: <538313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538313/commits/ec0eed094c47e6d958c479e0055cf6feab24df67
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 1fcb9f03564f..47da639e34af 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -10,6 +10,7 @@
   withQemu ? false,
   qemu,
   makeWrapper,
+  writableTmpDirAsHomeHook,
   OVMF,
 }:
 
@@ -49,6 +50,7 @@ buildGoModule (finalAttrs: {
     pkg-config
     which
     makeWrapper
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libvirt ];
@@ -61,7 +63,6 @@ buildGoModule (finalAttrs: {
     install out/minikube -Dt $out/bin
 
     wrapProgram $out/bin/minikube --set MINIKUBE_WANTUPDATENOTIFICATION false
-    export HOME=$PWD
 
     for shell in bash zsh fish; do
       $out/bin/minikube completion $shell > minikube.$shell
