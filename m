From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_1_34: init at 1.34.1+rke2r1
Date: Wed, 05 Nov 2025 11:13:59 +0000
Message-ID: <458790.patch.2c3b4887bcb7@nixpkgs.nixlore.dev>
In-Reply-To: <458790@nixpkgs.nixlore.dev>
References: <458790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458790/commits/2c3b4887bcb7626300137db36512fc7b1fd2128c
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.34.1%2Brke2r1
---
 .../cluster/rke2/1_34/images-versions.json    | 138 ++++++++++++++++++
 .../networking/cluster/rke2/1_34/versions.nix |  12 ++
 .../networking/cluster/rke2/default.nix       |  12 +-
 pkgs/top-level/all-packages.nix               |   1 +
 4 files changed, 162 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_34/images-versions.json
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_34/versions.nix

diff --git a/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json
new file mode 100644
index 000000000000..a4b5f96c040e
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_34/images-versions.json
@@ -0,0 +1,138 @@
+{
+  "images-calico-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "44daa073cffc8ff77ac45bc9e37baedb8407b2d47bc155bf21f4d341f5468174"
+  },
+  "images-calico-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "0e933785d49b17d0b6b4b44160e6270cba1ec8699c009c44cc819639fd112710"
+  },
+  "images-calico-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "7ba4c7932499f70738cea4ea5bfe4b2bcfadbff4bfffd595a042647f05830cbf"
+  },
+  "images-calico-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "cfdc02e557cb1f2e522e4c2e3d9935bbdbe45b256c2d9f7c5c1c8b30c7771092"
+  },
+  "images-canal-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "e1df8a2f3387a8afc067534da042a1176f7ec76f935933ecd5753d6ca2ca204a"
+  },
+  "images-canal-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "e0b97661a252fb2010c5475623e3c71c805769ad6f07934e4830737f745de0a6"
+  },
+  "images-canal-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "88bc80873be8c296f8794dd859f964f9fc56adc5cb7c1300fade249f9b6ac7e9"
+  },
+  "images-canal-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "c58aa1dadeaea61a62255bba1fc56be37ade2b9954ce92d72bb84946e7de316d"
+  },
+  "images-cilium-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "f7246b4da22df4aa3cb61bdcb11a11e25d08baae1397f02e0a91255ee6936bbe"
+  },
+  "images-cilium-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "dc5c2aafbff644826c122d4f9fff71d58054798cec254736f4600789ff20e3a1"
+  },
+  "images-cilium-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "efd5dfdd8e3c150bbe1f06b88421c3b686f62ffddfeb622d3fdb0ccd6202445d"
+  },
+  "images-cilium-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "6a701d26e01d23e919d9c39be490a40f8387c6c43d12df22ae1a6707f598ba1f"
+  },
+  "images-core-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "4d2d03bd545695993f6596343e3a9988c74a7d654990295c991ff7f07ce39bfc"
+  },
+  "images-core-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "f2d9d41db5cf1699f588bbb9fd5910989492294fab33601a592af5dfb51cf809"
+  },
+  "images-core-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "d1a752bce2a54974453831e4ca9bf3e826957ee5768f6ad5f6c541a7a0c839a6"
+  },
+  "images-core-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "966295c7f54cf38169cf8c2b785046cbfe47c6eca57c95c9e526a1464b6bb78c"
+  },
+  "images-flannel-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "17ace9aa358a8b613ea10c495c973ec8d985d4c959aab31abc59d91b15f90a46"
+  },
+  "images-flannel-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "a74dad72c20670c1c16dde96f59fcf2ad80006325d0a829d955d4b512ef11b1b"
+  },
+  "images-flannel-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "d4ffe9eb09e2f3375775982935f768afbf600e6073af0416d926b2c8315795ba"
+  },
+  "images-flannel-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "e46f8b0c0db64c70373c1b60e876580edaab6b4941ff6aff8740ea50985a2a1f"
+  },
+  "images-harvester-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "5b9f617297b41d71563a12def0ee2f45d54a52512da3633b7869e498f4a17e50"
+  },
+  "images-harvester-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "e02124169205911a2829cba064c0cd6230f62f676473676a6fbef83135fffb35"
+  },
+  "images-harvester-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "8692250cc8876241bfa011035ff96a80d279b370952c3f3432077f12bf0a2151"
+  },
+  "images-harvester-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "ce7ddbfc7b39984359fa9b141eb98711e5783233e5d51651d42966fe309761c1"
+  },
+  "images-multus-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "f2982e79105b5d8de817d067757f1c13575928d375ce8aec2d3641013eddefdc"
+  },
+  "images-multus-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "17828e0567b04f538d34c373849e495a7f9c493c4e22128256f5edd403f5e779"
+  },
+  "images-multus-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "d5d442a10b63fd48eb10a1201e02c8905a582acb662c34e93801222ae8ee198d"
+  },
+  "images-multus-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "4029375877ef6e5eaf5ca19d0dc283ae9909858c3c4c47dbf551d76de2785feb"
+  },
+  "images-traefik-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "67fe7c0c5a02328ae69556698927d5f21cc93a4203ba0a4a3656ce32074907c7"
+  },
+  "images-traefik-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "e8db873c40c54e8352a555a8ad88abcf67c09846477f1a687bb33a2b8ae0dfa1"
+  },
+  "images-traefik-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "9eb5ad3cf825ce353eaa57fc27e1fef90e08a582b524774006cdced526c8f4a3"
+  },
+  "images-traefik-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "939587177d312d9e34448f9705581bcbabed8ba9ce5d4448501cfe54c66e6b52"
+  },
+  "images-vsphere-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "0b9131f7cb9fb2a4598889d5c10c9ff900556d0e12c7770cb022ed766c55705c"
+  },
+  "images-vsphere-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.34.1%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "4fe9904f0f11245f12cadc8cd6805f400a8a21685143522b246135465a85b188"
+  }
+}
diff --git a/pkgs/applications/networking/cluster/rke2/1_34/versions.nix b/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
new file mode 100644
index 000000000000..40072eafcb7e
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_34/versions.nix
@@ -0,0 +1,12 @@
+{
+  rke2Version = "1.34.1+rke2r1";
+  rke2Commit = "98b87c78e2c5a09fd8ff07bcaf4f102db1894a93";
+  rke2TarballHash = "sha256-dRmIDXeZabWxknqPod0RLZfT3I20llXELJhuQgDQHIc=";
+  rke2VendorHash = "sha256-i8VS4NviyVxjTJpsO/sL9grYyUzy72Ql6m3qHbtnLnw=";
+  k8sImageTag = "v1.34.1-rke2r1-build20250910";
+  etcdVersion = "v3.6.4-k3s3-build20250908";
+  pauseVersion = "3.6";
+  ccmVersion = "v1.33.0-rc1.0.20250905195603-857412ae5891-build20250908";
+  dockerizedVersion = "v1.34.1-rke2r1";
+  imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
+}
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 3ae92345d3da..0b2ca46224cc 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -35,7 +35,17 @@ rec {
     }
   ) extraArgs;
 
+  rke2_1_34 = common (
+    (import ./1_34/versions.nix)
+    // {
+      updateScript = [
+        ./update-script.sh
+        "34"
+      ];
+    }
+  ) extraArgs;
+
   # Automatically set by update script
   rke2_stable = rke2_1_31;
-  rke2_latest = rke2_1_32;
+  rke2_latest = rke2_1_34;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 207202790f36..17fe6c11b1ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12167,6 +12167,7 @@ with pkgs;
     rke2_1_30
     rke2_1_31
     rke2_1_32
+    rke2_1_34
     rke2_stable
     rke2_latest
     ;
