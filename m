From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.yt6801: fix build for 6.16
Date: Sun, 03 Aug 2025 07:26:06 +0000
Message-ID: <430555.patch.85a69036a111@nixpkgs.nixlore.dev>
In-Reply-To: <430555@nixpkgs.nixlore.dev>
References: <430555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430555/commits/85a69036a111a8af8963276a1c6b9fbceb7d0428
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/yt6801/default.nix     | 10 ++++--
 .../linux/yt6801/kernel_6_16_fix.patch        | 33 +++++++++++++++++++
 2 files changed, 40 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/linux/yt6801/kernel_6_16_fix.patch

diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
index a7240b589603..470446e037ef 100644
--- a/pkgs/os-specific/linux/yt6801/default.nix
+++ b/pkgs/os-specific/linux/yt6801/default.nix
@@ -28,9 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kmod ];
 
-  patches = lib.optionals (lib.versionAtLeast kernel.version "6.15") [
-    ./kernel_6.15_fix.patch
-  ];
+  patches =
+    lib.optionals (lib.versionAtLeast kernel.version "6.15") [
+      ./kernel_6.15_fix.patch
+    ]
+    ++ lib.optionals (lib.versionAtLeast kernel.version "6.16") [
+      ./kernel_6_16_fix.patch
+    ];
 
   postPatch = ''
     substituteInPlace src/Makefile \
diff --git a/pkgs/os-specific/linux/yt6801/kernel_6_16_fix.patch b/pkgs/os-specific/linux/yt6801/kernel_6_16_fix.patch
new file mode 100644
index 000000000000..345905dc4f50
--- /dev/null
+++ b/pkgs/os-specific/linux/yt6801/kernel_6_16_fix.patch
@@ -0,0 +1,33 @@
+--- a/src/fuxi-gmac-phy.c	2025-08-03 00:00:00.000000000 +0000
++++ b/src/fuxi-gmac-phy.c	2025-08-03 00:00:00.000000000 +0000
+@@ -322,8 +322,10 @@
+ static void fxgmac_phy_link_poll(unsigned long data)
+ #endif
+ {
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(4,15,0))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6,16,0))
++    struct fxgmac_pdata *pdata = container_of(t, struct fxgmac_pdata, expansion.phy_poll_tm);
++#elif (LINUX_VERSION_CODE >= KERNEL_VERSION(4,15,0))
+     struct fxgmac_pdata *pdata = from_timer(pdata, t, expansion.phy_poll_tm);
+ #else
+     struct fxgmac_pdata *pdata = (struct fxgmac_pdata*)data;
+ #endif
+@@ -350,13 +352,17 @@
+
+ int fxgmac_phy_timer_init(struct fxgmac_pdata *pdata)
+ {
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(4,15,0))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6,16,0))
++    timer_setup(&pdata->expansion.phy_poll_tm, fxgmac_phy_link_poll, 0);
++#elif (LINUX_VERSION_CODE >= KERNEL_VERSION(4,15,0))
+     init_timer_key(&pdata->expansion.phy_poll_tm, NULL, 0, "fuxi_phy_link_update_timer", NULL);
+ #else
+     init_timer_key(&pdata->expansion.phy_poll_tm, 0, "fuxi_phy_link_update_timer", NULL);
+ #endif
+     pdata->expansion.phy_poll_tm.expires = jiffies + HZ / 2;
++#if (LINUX_VERSION_CODE < KERNEL_VERSION(6,16,0))
+     pdata->expansion.phy_poll_tm.function = (void *)(fxgmac_phy_link_poll);
++#endif
+ #if (LINUX_VERSION_CODE < KERNEL_VERSION(4,15,0))
+     pdata->expansion.phy_poll_tm.data = (unsigned long)pdata;
+ #endif
