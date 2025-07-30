From: "ZHANG Yuntian" <yt@radxa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ch9344: support Linux 6.16
Date: Wed, 30 Jul 2025 07:43:25 +0000
Message-ID: <429550.patch.6c1809192c42@nixpkgs.nixlore.dev>
In-Reply-To: <429550@nixpkgs.nixlore.dev>
References: <429550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429550/commits/6c1809192c42bf64a46abd6187eadbf6618fcba9
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ch9344/default.nix        |  1 +
 .../linux/ch9344/fix-linux-6-16-build.patch      | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ch9344/fix-linux-6-16-build.patch

diff --git a/pkgs/os-specific/linux/ch9344/default.nix b/pkgs/os-specific/linux/ch9344/default.nix
index 2f290467ace7..3a6d448b784f 100644
--- a/pkgs/os-specific/linux/ch9344/default.nix
+++ b/pkgs/os-specific/linux/ch9344/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
   patches = [
     ./fix-linux-6-12-build.patch
     ./fix-linux-6-15-build.patch
+    ./fix-linux-6-16-build.patch
   ];
 
   sourceRoot = "${src.name}/driver";
diff --git a/pkgs/os-specific/linux/ch9344/fix-linux-6-16-build.patch b/pkgs/os-specific/linux/ch9344/fix-linux-6-16-build.patch
new file mode 100644
index 000000000000..a66e4c4251e2
--- /dev/null
+++ b/pkgs/os-specific/linux/ch9344/fix-linux-6-16-build.patch
@@ -0,0 +1,16 @@
+diff --git a/ch9344.c b/ch9344.c
+index 36402c0..9f0df54 100644
+--- a/ch9344.c
++++ b/ch9344.c
+@@ -929,7 +929,11 @@ static void timer_function(unsigned long arg)
+ static void timer_function(struct timer_list *t)
+ {
+ 	unsigned char *buffer;
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 16, 0))
++	struct ch9344_ttyport *ttyport = timer_container_of(ttyport, t, timer);
++#else
+ 	struct ch9344_ttyport *ttyport = from_timer(ttyport, t, timer);
++#endif
+ 	int fifolen = kfifo_len(&ttyport->rfifo);
+ 	int len;
+ 
