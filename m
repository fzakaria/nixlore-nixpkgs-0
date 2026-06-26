From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] darwin.diskdev_cmds: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 06:53:12 +0000
Message-ID: <535508.patch.f95c28dbb5d5@nixpkgs.nixlore.dev>
In-Reply-To: <535508@nixpkgs.nixlore.dev>
References: <535508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535508/commits/f95c28dbb5d5f11f1a02c2f476b55fa70a4fa897
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/di/diskdev_cmds/meson.build.in | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/by-name/di/diskdev_cmds/meson.build.in b/pkgs/os-specific/darwin/by-name/di/diskdev_cmds/meson.build.in
index 00270488507a..ab4a184efaa9 100644
--- a/pkgs/os-specific/darwin/by-name/di/diskdev_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/by-name/di/diskdev_cmds/meson.build.in
@@ -114,7 +114,6 @@ executable(
     dependencies : [ apfs, libdisk ],
     include_directories : [ 'edt_fstab', 'fsck.tproj', 'mount_flags_dir' ],
     install : true,
-    link_args : host_machine.cpu_family() == 'x86_64' ? [ '-Wl,-undefined,dynamic_lookup' ] : [ ],
     sources : [
         'edt_fstab/edt_fstab.c',
         'mount.tproj/mount.c',
