From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rke2_1_37: init at 1.37.1+rke2r1
Date: Tue, 15 Sep 2026 21:53:47 +0000
Message-ID: <563724.patch.2c0020c88b04@nixpkgs.nixlore.dev>
In-Reply-To: <563724@nixpkgs.nixlore.dev>
References: <563724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563724/commits/2c0020c88b04499b6dcdad97870be7768ff15f0a
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.37.1%2Brke2r1
---
 .../cluster/rke2/1_37/images-versions.json    | 138 ++++++++++++++++++
 .../networking/cluster/rke2/1_37/versions.nix |  13 ++
 .../networking/cluster/rke2/builder.nix       |   4 +
 .../networking/cluster/rke2/default.nix       |   2 +
 pkgs/top-level/all-packages.nix               |   1 +
 5 files changed, 158 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_37/versions.nix

diff --git a/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
new file mode 100644
index 000000000000..31eb68edd874
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
@@ -0,0 +1,138 @@
+{
+  "images-calico-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "9933625c6b44a7dec195c6cc74554c33ffcce72d316c7bf7e8187bed4333d6b3"
+  },
+  "images-calico-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "043be2fdbb45579ecbc7fafe963b66804c2a9a7ee87713db57b296add4b3f12d"
+  },
+  "images-calico-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "46feb745081534e38e546af946d9065ef5807ce7dae8812aeecf6ca2baf65367"
+  },
+  "images-calico-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "91874f5f1aaa5a2e70095cea92a9a315fe733bc1b6591339292c24a652824007"
+  },
+  "images-canal-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "10e56f0e0d574a3e63ec48f0ac0aa9a3b1dc0e8158965b312e2003f6b5dde0a6"
+  },
+  "images-canal-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "294426213e146205f37037d2ab7bc629225d53a785e3f89d5a5f7405d2f0c98d"
+  },
+  "images-canal-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "b3ae5858b2c1653870a2e0b8035f33a1ca635f40c7591cb176ac12fb4f58038f"
+  },
+  "images-canal-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "4d8fd98cb7810f25bd67e5ee6b5b5dd9ef894f4a7064f10bcdc06d12856157ff"
+  },
+  "images-cilium-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "bc28fc3f809f3d586e0e1db856f79b7df6bee779bfcb3a0bf4963d94afb245b4"
+  },
+  "images-cilium-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "920fe0c6cccc2da9c7dccf5c998d279ab6745ee6c386d5990ce270c0e8325960"
+  },
+  "images-cilium-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "d634bc24cfa620649e9f7995744b973b0c6d56c4930bfa1281e4ed6b58f0866a"
+  },
+  "images-cilium-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "c62103768bc0cefdd4d99687664f8031a5ca9d76858a5a12e91e9bfe417e26ab"
+  },
+  "images-core-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "9cb92353f8610d1d0a75fdde2f9f7d5d3eae2ee01af3acb18f2c4c9b91fb03ae"
+  },
+  "images-core-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "e15256a50156259f920537be98abaac23396d09bc443374571830b84d8ea978e"
+  },
+  "images-core-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "82f504aec15804828c126620490c94f5d7f1d05418b0e85b5645ad91657d3b9a"
+  },
+  "images-core-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "f1411256c867736e66248f14373ad4662a519392518a09eb6670d9dac0c39c1b"
+  },
+  "images-flannel-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "d615198d253d8d3a2ec52815be017f286f40b8d5ea21acf2df2e22fc5cd8f219"
+  },
+  "images-flannel-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "60ab2086db11ec872a191c560ff9ae4a18d42ae57745892ff79db2b6b31486c3"
+  },
+  "images-flannel-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "bc26fbafeb06d846f11eec40bd19d3c8a5d195f285a5373e5ad1827e85416213"
+  },
+  "images-flannel-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "8a6b05ac2b4722316eb4d404a648634a2a06cad12d729322c96b24cfdd6380ec"
+  },
+  "images-harvester-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "4b408c368f69ee833a101395593ae24f25ad1522d0f936aac3e9e32bdcbfab7b"
+  },
+  "images-harvester-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "42d35db6057a91b55d4f1fe9293a1169ebe37df897e0e8440143710f975ae57c"
+  },
+  "images-harvester-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "a00fe038f63c91b7c6bbe0bb2a570c67f9c6656a01854ec58e6708903994da18"
+  },
+  "images-harvester-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "61e8ab803b85cc69e03f60f098b2141b6b7f84ce87e1a8d771c822fb181bd1d4"
+  },
+  "images-ingress-nginx-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
+    "sha256": "071f1d8ef4abe948713e3b557efb5270db99d8e84bceb4ec635af10ea847ca14"
+  },
+  "images-ingress-nginx-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
+    "sha256": "d5b7d3f12de0799cebf84fc6260fc4f093f2837c5fef6fc84849d8f1da5cbc22"
+  },
+  "images-ingress-nginx-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
+    "sha256": "6f5103cd00bf1321bcd04a706f5fb37fb7cb1770ec0877c4f59b28823d8579bc"
+  },
+  "images-ingress-nginx-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
+    "sha256": "ae55e099bc706ff46166843107097f61518d3c0a7832c3f71ba1171e4506d497"
+  },
+  "images-multus-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "d5efcc7c6c73b1b1074e3d2d05abe8257c5dd855fcb16f74a5b25e46fdce8388"
+  },
+  "images-multus-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "fe86c55eb4c87190391670533c9b1f01944e3e8270dd40ea0e5e1155d01fcfcd"
+  },
+  "images-multus-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "821fa96604c1882591914ae6f90f3236e13ea4ebef9f8337743e5850eae83b62"
+  },
+  "images-multus-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "1becdd1f86739dbbc6fc80d17afe40b8c0bd2d84b5e8964a0d1e7132f219d122"
+  },
+  "images-vsphere-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "fd8d68decd7acaec3cc632de6e7ec42c7fbacb60a3b7fade9535fc04774cde15"
+  },
+  "images-vsphere-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.1%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "d45b40308a549669f2b0c375aa07e9dcda8aef01c27749b00e71aaf2611de995"
+  }
+}
diff --git a/pkgs/applications/networking/cluster/rke2/1_37/versions.nix b/pkgs/applications/networking/cluster/rke2/1_37/versions.nix
new file mode 100644
index 000000000000..861706591284
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_37/versions.nix
@@ -0,0 +1,13 @@
+{
+  rke2Version = "1.37.1+rke2r1";
+  rke2Commit = "bb33a3e8f191b46f773bd4eae2fe471927126c1b";
+  rke2TarballHash = "sha256-ezTW6Xhf3hxizz6Lv/aa9NjaXa0z9fANAsaoEY1W6v4=";
+  rke2VendorHash = "sha256-vvKAp2VgId0H9kxNrJos+ANPFgc3MV3cNdeUvFv+io0=";
+  k8sImageTag = "v1.37.1-rke2r1-build20260924";
+  etcdVersion = "v3.7.1-k3s3-build20260915";
+  pauseVersion = "3.10.2";
+  ccmVersion = "v1.37.1-0.20260915225838-315ede265f11-build20260916";
+  dockerizedVersion = "v1.37.1-rke2r1";
+  helmJobVersion = "v0.13.3-build20260909";
+  imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
+}
diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index 1ed6964d8f15..620aedb745ae 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -42,6 +42,8 @@ lib:
   systemd,
   gnugrep,
   gnused,
+  nftables,
+  gawk,
 
   # Testing dependencies
   nixosTests,
@@ -149,6 +151,8 @@ buildGoModule (finalAttrs: {
           systemd
           gnugrep
           gnused
+          nftables
+          gawk
         ]
       } \
       --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index f700b92abb0f..4829d9c444d3 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -11,6 +11,8 @@ rec {
 
   rke2_1_36 = common (import ./1_36/versions.nix) extraArgs;
 
+  rke2_1_37 = common (import ./1_37/versions.nix) extraArgs;
+
   # Automatically set by update script, changes shouldn't be backported
   rke2_stable = rke2_1_35;
   rke2_latest = rke2_1_36;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08a0e957ff59..0a8c3869e2ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8767,6 +8767,7 @@ with pkgs;
     rke2_1_34
     rke2_1_35
     rke2_1_36
+    rke2_1_37
     rke2_stable
     rke2_latest
     ;
