From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: add fuse support
Date: Mon, 02 Mar 2026 09:48:59 +0000
Message-ID: <495768.patch.c77780f9bae8@nixpkgs.nixlore.dev>
In-Reply-To: <495768@nixpkgs.nixlore.dev>
References: <495768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495768/commits/c77780f9bae8870e6b8cb49fd6abf4bc513de240
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 006fbf16a6eb6e58c28778587b3ce6614af36bce)
---
 pkgs/applications/virtualization/qemu/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index c62b5cc27db1..dd78ec079284 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -88,6 +88,8 @@
   tpmSupport ? !minimal,
   uringSupport ? stdenv.hostPlatform.isLinux && !userOnly,
   liburing,
+  fuseSupport ? stdenv.hostPlatform.isLinux && !minimal,
+  fuse3,
   canokeySupport ? false,
   canokey-qemu,
   capstoneSupport ? !minimal,
@@ -241,6 +243,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals libiscsiSupport [ libiscsi ]
   ++ lib.optionals smbdSupport [ samba ]
   ++ lib.optionals uringSupport [ liburing ]
+  ++ lib.optionals fuseSupport [ fuse3 ]
   ++ lib.optionals canokeySupport [ canokey-qemu ]
   ++ lib.optionals capstoneSupport [ capstone ]
   ++ lib.optionals valgrindSupport [ valgrind-light ];
@@ -325,6 +328,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional libiscsiSupport "--enable-libiscsi"
   ++ lib.optional smbdSupport "--smbd=${samba}/bin/smbd"
   ++ lib.optional uringSupport "--enable-linux-io-uring"
+  ++ lib.optional fuseSupport "--enable-fuse"
   ++ lib.optional canokeySupport "--enable-canokey"
   ++ lib.optional capstoneSupport "--enable-capstone"
   ++ lib.optional (!pluginsSupport) "--disable-plugins"
