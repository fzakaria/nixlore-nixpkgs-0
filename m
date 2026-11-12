From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: Revert enable libudev support in userspace
Date: Thu, 12 Nov 2026 15:26:26 +0000
Message-ID: <587236.patch.0228ce407f1a@nixpkgs.nixlore.dev>
In-Reply-To: <587236@nixpkgs.nixlore.dev>
References: <587236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587236/commits/0228ce407f1a9ce2f12261588748953a89ee6f0b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke at least one non-udev consumer in-tree and has the risk for
affecting non-udev users out of tree. Reverting before branch off.

This reverts commit fb689dccad95876f65c279c735168ce4f1e79a36.

Reverts #578121
---
 pkgs/os-specific/linux/zfs/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index d2678594ed09..e2b064493a44 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -26,7 +26,6 @@ let
       gnugrep,
       gnused,
       systemdMinimal,
-      systemdLibs,
       smartmontools,
       enableMail ? false,
       sysstat,
@@ -190,7 +189,6 @@ let
           zlib
           libuuid
           attr
-          systemdLibs
           libtirpc
           pam
           bashNonInteractive
