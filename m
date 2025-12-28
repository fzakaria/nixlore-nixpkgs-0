From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: raise max number of fds in g_poll to 4096 (on darwin)
Date: Sun, 28 Dec 2025 22:53:32 +0000
Message-ID: <474904.patch.c5160c341fd4@nixpkgs.nixlore.dev>
In-Reply-To: <474904@nixpkgs.nixlore.dev>
References: <474904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474904/commits/c5160c341fd408f3dbdae32393ae9c95fbc56b53
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should help with nixpkgs VMs hanging on darwin due to overflow in
opened /nix/store/ files when running beefy VMs with lots of processes /
services.

Also see: https://gitlab.gnome.org/GNOME/glib/-/merge_requests/4953
---
 pkgs/by-name/gl/glib/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 887d6617d8ef..dd111413c482 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -238,12 +238,24 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error=nonnull"
-      # Default for release buildtype but passed manually because
-      # we're using plain
-      "-DG_DISABLE_CAST_CHECKS"
-    ];
+    NIX_CFLAGS_COMPILE = toString (
+      [
+        "-Wno-error=nonnull"
+        # Default for release buildtype but passed manually because
+        # we're using plain
+        "-DG_DISABLE_CAST_CHECKS"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # Increase number of fds supported by g_poll to 4096. Specifically useful
+        # for beefy nixpkgs qemu VMs with lots of services that mount nix store
+        # via 9p (each binary and shared library inside a VM allocating a fd).
+        #
+        # MR to the same effect posted upstream:
+        # https://gitlab.gnome.org/GNOME/glib/-/merge_requests/4953
+        "-D_DARWIN_UNLIMITED_SELECT"
+        "-DFD_SETSIZE=4096"
+      ]
+    );
   };
 
   postPatch = ''
