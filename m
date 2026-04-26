From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: ship upstream tmpfiles.d configuration
Date: Sun, 26 Apr 2026 17:01:31 +0000
Message-ID: <513741.patch.51aa6df563f7@nixpkgs.nixlore.dev>
In-Reply-To: <513741@nixpkgs.nixlore.dev>
References: <513741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513741/commits/51aa6df563f7e1b0d9dd2ca6ee183e74e50085de
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ceph does have some (very minor) *tmpfiles.d* configuration which would be useful to ship.
However the upstream build process relegates installing those files to the distro packaging, which in our case is here.
For a more in-depth explanation there is [a summary comment on my research](https://redirect.github.com/NixOS/nixpkgs/pull/512912#discussion_r3143802592) in the PR where this was brought up.

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/ce/ceph/ceph.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index 0821b296aa4b..aa6730cd327f 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -352,10 +352,13 @@ stdenv.mkDerivation {
     # silently drop it with misconfigurations.
     test -f $out/bin/ceph-volume
 
+    install -m 0644 -D $src/systemd/ceph.tmpfiles.d $out/lib/tmpfiles.d/ceph.conf
+
     # Assert that getopt patch from preConfigure covered all instances
     ! grep -F -r 'GETOPT=getopt' $out
     ! grep -F -r 'GETOPT=/usr/local/bin/getopt' $out
 
+    # client output
     mkdir -p $client/{bin,etc,$sitePackages,share/bash-completion/completions}
     cp -r $out/bin/{ceph,.ceph-wrapped,rados,rbd,rbdmap} $client/bin
     cp -r $out/bin/ceph-{authtool,conf,dencoder,rbdnamer,syn} $client/bin
