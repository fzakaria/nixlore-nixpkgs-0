From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] buildah: adjust binaries required for netavark
Date: Fri, 25 Sep 2026 16:09:51 +0000
Message-ID: <566901.patch.e5541038e144@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901/commits/e5541038e144a4ee7fb8431b947ad208b4333c24
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildah/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/buildah/package.nix b/pkgs/by-name/bu/buildah/package.nix
index a26c2e156307..c7d22caaad93 100644
--- a/pkgs/by-name/bu/buildah/package.nix
+++ b/pkgs/by-name/bu/buildah/package.nix
@@ -9,10 +9,9 @@
   runc, # Default container runtime
   crun, # Container runtime (default with cgroups v2 for podman/buildah)
   conmon, # Container runtime monitor
-  slirp4netns, # User-mode networking for unprivileged namespaces
   fuse-overlayfs, # CoW for images, much faster than default vfs
   util-linuxMinimal, # nsenter
-  iptables,
+  nftables,
   aardvark-dns,
   netavark,
   passt,
@@ -26,10 +25,9 @@ let
       runc
       crun
       conmon
-      slirp4netns
       fuse-overlayfs
       util-linuxMinimal
-      iptables
+      nftables
     ]
     ++ extraPackages
   );
