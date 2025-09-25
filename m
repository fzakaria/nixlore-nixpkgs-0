From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: openssh required for machine subcommand
Date: Thu, 25 Sep 2025 20:37:15 +0000
Message-ID: <446151.patch.98cc48eb8e83@nixpkgs.nixlore.dev>
In-Reply-To: <446151@nixpkgs.nixlore.dev>
References: <446151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446151/commits/98cc48eb8e83a10b6618c9a6d82086084b548df5
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 19ec18e3dbab..fedea03fee7d 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -28,6 +28,7 @@
   nftables,
   iptables,
   iproute2,
+  openssh,
   catatonit,
   gvproxy,
   aardvark-dns,
@@ -43,7 +44,8 @@ let
   # do not add qemu to this wrapper, store paths get written to the podman vm config and break when GCed
 
   binPath = lib.makeBinPath (
-    lib.optionals stdenv.hostPlatform.isLinux [
+    [ openssh ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       fuse-overlayfs
       util-linuxMinimal
       iptables
