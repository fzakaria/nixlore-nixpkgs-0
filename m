From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] minikube: add prefix PATH to wrapped minikube when building with qemu
Date: Sat, 11 Jul 2026 20:18:46 +0000
Message-ID: <540846.patch.5422674d2cf9@nixpkgs.nixlore.dev>
In-Reply-To: <540846@nixpkgs.nixlore.dev>
References: <540846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540846/commits/5422674d2cf939f727e53d5a9df63276f819bb74
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 4a96b87c1aeb..09713f7847c0 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -72,7 +72,11 @@ buildGoModule (finalAttrs: {
     installBin out/minikube
 
     wrapProgram $out/bin/minikube --set MINIKUBE_WANTUPDATENOTIFICATION false \
-      --prefix PATH : ${lib.makeBinPath (lib.optionals stdenv.hostPlatform.isLinux [ libvirt ])} \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          lib.optionals withQemu [ qemu ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libvirt ]
+        )
+      } \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath (lib.optionals stdenv.hostPlatform.isLinux [ libvirt ])
       }
