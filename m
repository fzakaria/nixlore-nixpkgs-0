From: "Jason Miller" <aidenn0@geocities.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: Enable NVSv4 only servers
Date: Thu, 29 Oct 2026 04:43:09 +0000
Message-ID: <580381.patch.a64855d00872@nixpkgs.nixlore.dev>
In-Reply-To: <580381@nixpkgs.nixlore.dev>
References: <580381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580381/commits/a64855d00872eaf1d6f579f2856524a9e7dd0304
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NFSv4-only servers offer several advantages (most notably allowing NFS
to work with only a single port).  Other distributions enable this
option already.
---
 pkgs/by-name/nf/nfs-utils/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index f99cab7fb68f..a02ad648ad80 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-statedir=/var/lib/nfs"
     "--with-krb5=${lib.getLib libkrb5}"
     "--enable-libmount-mount"
+    "--enable-nfsv4server"
     "--with-pluginpath=${placeholder "lib"}/lib/libnfsidmap" # this installs libnfsidmap
     "--with-rpcgen=${buildPackages.rpcsvc-proto}/bin/rpcgen"
     "--with-modprobedir=${placeholder "out"}/etc/modprobe.d"
