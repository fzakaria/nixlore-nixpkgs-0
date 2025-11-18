From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: When ZFS is calling external helper scripts (such as stuff from /etc/zfs/zpool.d or zfs_prepare_disk it uses reduced PATH. This fixes it to use NixOS system path, and not FHS.
Date: Tue, 18 Nov 2025 22:52:23 +0000
Message-ID: <463028.patch.f0621fcf7ac7@nixpkgs.nixlore.dev>
In-Reply-To: <463028@nixpkgs.nixlore.dev>
References: <463028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463028/commits/f0621fcf7ac7b912baa7d46c6eaeade206a7d7c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5dc0eaf3a14fd9ce8012ce898812228c47a9265b)
---
 pkgs/os-specific/linux/zfs/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 3a60b8216037..1560f858249a 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -133,6 +133,11 @@ let
                ]
              }"
 
+          # substitute path that ZFS will pass on when calling external helper scripts (/etc/zfs/zpool.d/*, zfs_prepare_disk)
+          substituteInPlace ./lib/libzfs/libzfs_util.c \
+            --replace-fail \"PATH=/bin:/sbin:/usr/bin:/usr/sbin\" \
+            \"PATH=/run/wrappers/bin:/run/current-system/sw/bin:/run/current-system/sw/sbin\"
+
           substituteInPlace ./config/zfs-build.m4 \
             --replace-fail "bashcompletiondir=/etc/bash_completion.d" \
               "bashcompletiondir=$out/share/bash-completion/completions"
