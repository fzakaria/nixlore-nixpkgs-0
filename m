From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: increase FD_SETSIZE on darwin to 4096
Date: Mon, 29 Dec 2025 00:01:21 +0000
Message-ID: <474914.patch.81fffbffbafa@nixpkgs.nixlore.dev>
In-Reply-To: <474914@nixpkgs.nixlore.dev>
References: <474914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474914/commits/81fffbffbafa17bc1e7596f51204949ad4567de0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some software could benefit from more fds supported by select(). For
example, this should help with nixpkgs VMs hanging on darwin due to
overflow in opened /nix/store/ files when running beefy VMs with lots of
processes / services. (See: [1] for some details.)

In the case of qemu, we can apply the macro override narrowly to glib
[2], but considering there's no practical reason to limit FD_SETSIZE to
1024 entries (except the need to pass POSIX certification), and since
alternative interfaces (poll or kqueue) have their own limitations (e.g.
no support for device files), this patch applies higher limit value
across the board for all nixpkgs packages.

The exact value - 4096 - is picked to serve the nixpkgs qemu VM use case
(based on my observations). If we ever believe 4096 is still not enough,
we can bump it further as needed (while understanding that increasing
the limit necessarily increases memory taken by fd set structures used
by select API).

[1] https://gitlab.gnome.org/GNOME/glib/-/merge_requests/4953
[2] https://github.com/NixOS/nixpkgs/pull/474904
---
 pkgs/build-support/cc-wrapper/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index fe23d342a014..fb6c070207ed 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -916,6 +916,11 @@ stdenvNoCC.mkDerivation {
       echo "-D__ANDROID_API__=${targetPlatform.androidSdkVersion}" >> $out/nix-support/cc-cflags
     ''
 
+    # Increase FD_SETSIZE on Darwin from default 1024 to 4096.
+    + optionalString targetPlatform.isDarwin ''
+      echo "-D_DARWIN_UNLIMITED_SELECT -DFD_SETSIZE=4096" >> $out/nix-support/cc-cflags
+    ''
+
     # There are a few tools (to name one libstdcxx5) which do not work
     # well with multi line flags, so make the flags single line again
     + ''
