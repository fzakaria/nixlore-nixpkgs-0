From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] minimal-bootstrap.binutils-static: set sysroot
Date: Sat, 28 Nov 2026 08:30:03 +0000
Message-ID: <594495.patch.e7ffd788d564@nixpkgs.nixlore.dev>
In-Reply-To: <594495@nixpkgs.nixlore.dev>
References: <594495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594495/commits/e7ffd788d564b472ff250fe56e4f4ac5c49775ac
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once we begin using a cross-linker out of this stage of the bootstrap,
we will need its sysroot to be set. Otherwise it will not search the
RUNPATH properly.
---
 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index b23c299b9da9..ffbeba523e76 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -60,7 +60,11 @@ let
     # Turn on --enable-new-dtags by default to make the linker set
     # RUNPATH instead of RPATH on binaries.  This is important because
     # RUNPATH can be overridden using LD_LIBRARY_PATH at runtime.
+    # Also, set sysroot. This has the undocumented effect that a cross-
+    # linker will search the RUNPATH of dependency .so's, matching a
+    # native linker's behavior with or without a sysroot configured.
     "--enable-new-dtags"
+    "--with-sysroot=/"
 
     # By default binutils searches $libdir for libraries. This brings in
     # libbfd and libopcodes into a default visibility. Drop default lib
