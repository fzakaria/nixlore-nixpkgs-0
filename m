From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minikube: Add socket_vmnet support when building withQemu on darwin
Date: Sat, 18 Jul 2026 08:19:38 +0000
Message-ID: <543157.patch.0798b868b6ea@nixpkgs.nixlore.dev>
In-Reply-To: <543157@nixpkgs.nixlore.dev>
References: <543157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543157/commits/0798b868b6eadc1892858b69fb265cf43535d634
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 791e29f09485..af3206d413a1 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -9,6 +9,7 @@
   libvirt,
   withQemu ? false,
   qemu,
+  socket-vmnet,
   withVfkit ? false,
   vfkit,
   makeWrapper,
@@ -77,10 +78,16 @@ buildGoModule (finalAttrs: {
       --prefix PATH : ${
         lib.makeBinPath (
           lib.optionals withQemu [ qemu ]
-          ++ lib.optionals stdenv.hostPlatform.isLinux [ libvirt ]
+          ++ lib.optionals (withQemu && stdenv.hostPlatform.isDarwin) [ socket-vmnet ]
           ++ lib.optionals (withVfkit && stdenv.hostPlatform.isDarwin) [ vfkit ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [ libvirt ]
         )
       } \
+      ${
+        lib.optionalString (
+          withQemu && stdenv.hostPlatform.isDarwin
+        ) ''--set MINIKUBE_SOCKET_VMNET_CLIENT_PATH "${lib.getExe' socket-vmnet "socket_vmnet_client"}"''
+      } \
       ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [ libvirt ]
       }"}
