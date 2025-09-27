From: "Moinak Bhattacharyya" <moinakb001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpp: add config option to enable SKB-only AF-XDP interfaces This adds universal support for all network cards, but is slower than the native/auto XDP mode. So, gating this behind a conditional which is default false
Date: Sat, 27 Sep 2025 05:40:04 +0000
Message-ID: <446546.patch.18d589720164@nixpkgs.nixlore.dev>
In-Reply-To: <446546@nixpkgs.nixlore.dev>
References: <446546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446546/commits/18d5897201643a094516016c9724409ce19d747d
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpp/package.nix        | 12 +++++++++---
 pkgs/by-name/vp/vpp/use-skb-mode.patch | 10 ++++++++++
 2 files changed, 19 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/vp/vpp/use-skb-mode.patch

diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
index a5811c7b7674..a74d78ebcf79 100644
--- a/pkgs/by-name/vp/vpp/package.nix
+++ b/pkgs/by-name/vp/vpp/package.nix
@@ -24,6 +24,7 @@
   enableDpdk ? true,
   enableRdma ? true,
   enableAfXdp ? true,
+  enableAfXdpSkbMode ? false,
 }:
 
 let
@@ -115,9 +116,14 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  patches = lib.optionals enableAfXdp [
-    ./use-dynamic-libxdp-libbpf.patch
-  ];
+  patches = lib.optionals enableAfXdp (
+    [
+      ./use-dynamic-libxdp-libbpf.patch
+    ]
+    ++ lib.optionals enableAfXdpSkbMode [
+      ./use-skb-mode.patch
+    ]
+  );
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/vp/vpp/use-skb-mode.patch b/pkgs/by-name/vp/vpp/use-skb-mode.patch
new file mode 100644
index 000000000000..c9959778f051
--- /dev/null
+++ b/pkgs/by-name/vp/vpp/use-skb-mode.patch
@@ -0,0 +1,10 @@
+--- a/plugins/af_xdp/device.c    2025-09-13 07:41:51.520416000 -0500
++++ b/plugins/af_xdp/device.c   2025-09-13 07:57:19.620421900 -0500
+@@ -330,6 +330,7 @@
+   sock_config.rx_size = args->rxq_size;
+   sock_config.tx_size = args->txq_size;
+   sock_config.bind_flags = XDP_USE_NEED_WAKEUP;
++  sock_config.xdp_flags = XDP_FLAGS_SKB_MODE;
+   switch (args->mode)
+     {
+     case AF_XDP_MODE_AUTO:
