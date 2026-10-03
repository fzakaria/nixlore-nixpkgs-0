From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] linux: install vmlinux in the dev output for all kernels
Date: Sat, 03 Oct 2026 15:08:02 +0000
Message-ID: <569868.patch.429ac51fa88e@nixpkgs.nixlore.dev>
In-Reply-To: <569868@nixpkgs.nixlore.dev>
References: <569868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569868/commits/429ac51fa88e5480e1abadacd0f75d2f93ede443
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously vmlinux (and therefore its .BTF section) was only copied to the
dev output for modular kernels. BPF CO-RE consumers need the kernel's BTF
regardless of whether modules are enabled, so always populate $dev.
---
 pkgs/os-specific/linux/kernel/build.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 390238c89ba0..21e8b11290c8 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -188,11 +188,13 @@ lib.makeOverridable (
       "pic"
     ];
 
-    ${if isModular then "outputs" else null} = [
+    # `dev` carries `vmlinux` (with its .BTF section) so that BPF consumers
+    # (e.g. systemd's nsresourced/mountfsd) can derive a matching vmlinux.h.
+    outputs = [
       "out"
       "dev"
-      "modules"
-    ];
+    ]
+    ++ lib.optional isModular "modules";
 
     # We remove a bunch of stuff that is symlinked from other places to save space,
     # which trips the broken symlink check. So, just skip it. We'll know if it explodes.
@@ -357,10 +359,11 @@ lib.makeOverridable (
       cd $buildRoot
     '';
 
-    postInstall = optionalString isModular ''
+    postInstall = ''
       mkdir -p $dev
       cp vmlinux $dev/
-
+    ''
+    + optionalString isModular ''
       mkdir -p $dev/lib/modules/${modDirVersion}/build/scripts
       # Installing from source dir instead of $buildRoot so as to omit intermediate artifacts.
       cp -rL ../scripts/gdb/ $dev/lib/modules/${modDirVersion}/build/scripts
