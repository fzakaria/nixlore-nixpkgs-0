From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.drbd: fix build with Linux 6.18.57
Date: Tue, 20 Oct 2026 02:16:40 +0000
Message-ID: <576199.patch.233bafc4a737@nixpkgs.nixlore.dev>
In-Reply-To: <576199@nixpkgs.nixlore.dev>
References: <576199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576199/commits/233bafc4a7373f9e8ff4268de6a104ab36eb17b4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the bind() portion of upstream 57c336f7.

Linux 6.18.57 converted bind() to sockaddr_unsized while keeping the old
connect() signature. Detect the new type and retain the compatibility
rewrite for older kernels.

Not-cherry-picked-because: master addressed it by bumping version to
9.3.2, which introduced default behavior changes:
https://github.com/NixOS/nixpkgs/pull/527222

Assisted-by: Codex, GPT-6.1-Sol medium
---
 pkgs/os-specific/linux/drbd/driver.nix        |  2 +
 .../linux/drbd/sockaddr-unsized.patch         | 76 +++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/os-specific/linux/drbd/sockaddr-unsized.patch

diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
index 612dfc0c4fa2..420f7ba7069e 100644
--- a/pkgs/os-specific/linux/drbd/driver.nix
+++ b/pkgs/os-specific/linux/drbd/driver.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2ff9XtSlUnJG5y6qrRYGTgQiZdEnzywKaKR96ItF8Zw=";
   };
 
+  patches = [ ./sockaddr-unsized.patch ];
+
   hardeningDisable = [ "pic" ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies ++ [
diff --git a/pkgs/os-specific/linux/drbd/sockaddr-unsized.patch b/pkgs/os-specific/linux/drbd/sockaddr-unsized.patch
new file mode 100644
index 000000000000..3b3be787b78d
--- /dev/null
+++ b/pkgs/os-specific/linux/drbd/sockaddr-unsized.patch
@@ -0,0 +1,76 @@
+Backport the bind() changes from upstream commit
+57c336f7b6ae66039f6787fa74576c83f23e633a:
+https://github.com/LINBIT/drbd/commit/57c336f7b6ae66039f6787fa74576c83f23e633a
+
+Linux 6.18.57 backported sockaddr_unsized for bind(), but not connect().
+Keep the connect() calls unchanged and detect the new type so older kernels
+continue to use sockaddr.
+
+diff --git a/drbd/drbd-kernel-compat/cocci/struct_sockaddr_unsized__no_present.cocci b/drbd/drbd-kernel-compat/cocci/struct_sockaddr_unsized__no_present.cocci
+new file mode 100644
+--- /dev/null
++++ b/drbd/drbd-kernel-compat/cocci/struct_sockaddr_unsized__no_present.cocci
+@@ -0,0 +1,4 @@
++@@
++@@
++- struct sockaddr_unsized
+++ struct sockaddr
+diff --git a/drbd/drbd-kernel-compat/gen_patch_names.c b/drbd/drbd-kernel-compat/gen_patch_names.c
+--- a/drbd/drbd-kernel-compat/gen_patch_names.c
++++ b/drbd/drbd-kernel-compat/gen_patch_names.c
+@@ -668,6 +668,9 @@ int main(int argc, char **argv)
+ 	patch(1, "timer_container_of", true, false,
+ 	      COMPAT_HAVE_TIMER_CONTAINER_OF, "present");
+ 
++	patch(1, "struct_sockaddr_unsized", true, false,
++	      COMPAT_HAVE_STRUCT_SOCKADDR_UNSIZED, "present");
++
+ /* #define BLKDEV_ISSUE_ZEROOUT_EXPORTED */
+ /* #define BLKDEV_ZERO_NOUNMAP */
+ 
+diff --git a/drbd/drbd-kernel-compat/tests/have_struct_sockaddr_unsized.c b/drbd/drbd-kernel-compat/tests/have_struct_sockaddr_unsized.c
+new file mode 100644
+--- /dev/null
++++ b/drbd/drbd-kernel-compat/tests/have_struct_sockaddr_unsized.c
+@@ -0,0 +1,3 @@
++#include <linux/socket.h>
++
++struct sockaddr_unsized x;
+diff --git a/drbd/drbd_transport_lb-tcp.c b/drbd/drbd_transport_lb-tcp.c
+--- a/drbd/drbd_transport_lb-tcp.c
++++ b/drbd/drbd_transport_lb-tcp.c
+@@ -624,6 +624,6 @@ dtl_try_connect(struct drbd_transport *transport, struct dtl_path *path, struct
+ 	 */
+ 	what = "bind before connect";
+-	err = sock->ops->bind(sock, (struct sockaddr *) &my_addr, path->path.my_addr_len);
++	err = sock->ops->bind(sock, (struct sockaddr_unsized *) &my_addr, path->path.my_addr_len);
+ 	if (err < 0)
+ 		goto out;
+ 
+@@ -1079,6 +1079,6 @@ static int dtl_init_listener(struct drbd_transport *transport,
+ 		: sizeof(struct sockaddr_in);
+ 
+-	err = s_listen->ops->bind(s_listen, (struct sockaddr *)&my_addr, addr_len);
++	err = s_listen->ops->bind(s_listen, (struct sockaddr_unsized *)&my_addr, addr_len);
+ 	if (err < 0) {
+ 		what = "bind before listen";
+ 		goto out;
+diff --git a/drbd/drbd_transport_tcp.c b/drbd/drbd_transport_tcp.c
+--- a/drbd/drbd_transport_tcp.c
++++ b/drbd/drbd_transport_tcp.c
+@@ -496,6 +496,6 @@ static int dtt_try_connect(struct dtt_path *path, struct socket **ret_socket)
+ 	*/
+ 	what = "bind before connect";
+-	err = socket->ops->bind(socket, (struct sockaddr *) &my_addr, path->path.my_addr_len);
++	err = socket->ops->bind(socket, (struct sockaddr_unsized *) &my_addr, path->path.my_addr_len);
+ 	if (err < 0)
+ 		goto out;
+ 
+@@ -1031,6 +1031,6 @@ static int dtt_init_listener(struct drbd_transport *transport,
+ 		: sizeof(struct sockaddr_in);
+ 
+-	err = s_listen->ops->bind(s_listen, (struct sockaddr *)&my_addr, addr_len);
++	err = s_listen->ops->bind(s_listen, (struct sockaddr_unsized *)&my_addr, addr_len);
+ 	if (err < 0) {
+ 		what = "bind before listen";
+ 		goto out;
