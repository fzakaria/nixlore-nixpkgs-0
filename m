From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_1_33: init at 1.33.5+rke2r1
Date: Tue, 05 Aug 2025 14:31:46 +0000
Message-ID: <431186.patch.59640de30b81@nixpkgs.nixlore.dev>
In-Reply-To: <431186@nixpkgs.nixlore.dev>
References: <431186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431186/commits/59640de30b81e2c9a37d36d25a663fffac9ef0e6
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.33.5%2Brke2r1
---
 .../cluster/rke2/1_33/images-versions.json    | 138 ++++++++++++++++++
 .../networking/cluster/rke2/1_33/versions.nix |  12 ++
 .../networking/cluster/rke2/default.nix       |  12 +-
 pkgs/top-level/all-packages.nix               |   1 +
 4 files changed, 162 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_33/images-versions.json
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_33/versions.nix

diff --git a/pkgs/applications/networking/cluster/rke2/1_33/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_33/images-versions.json
new file mode 100644
index 000000000000..662cf16e64b7
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_33/images-versions.json
@@ -0,0 +1,138 @@
+{
+  "images-calico-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "4822c109b63d16e6e43f9ba2a6a63c3c95d845756319e7fb357c3975bca836c1"
+  },
+  "images-calico-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "83c9a7ce50c43727576bb6386197ec9631b2ba82e7745200e2dd65a4cd91cc3a"
+  },
+  "images-calico-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "f9b3d1f0d363e5d4f64ba9d374aa62236e6489765c59d84ff1c59d031245bfed"
+  },
+  "images-calico-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "382eb06cc51f8a1298ccc07f4cf44c31fab3bc874f63373ca2952a9a321885cb"
+  },
+  "images-canal-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "dd2a8599c63b5e547903f5c8b5ad0b328a31730b42120f1305d3ce5f942903cb"
+  },
+  "images-canal-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "bff7dfac0379c578d0804a3bd12efd689e189254c9d6a687fcf0f81e308a8d57"
+  },
+  "images-canal-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "f47d9b067b4224342e3e54bb1d510fc09c43c7152f41b600c36f0e9f2f2dbcba"
+  },
+  "images-canal-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "2012d17feea12d0e435f91d99538aa55d7b1d6f90082cf4074c4fefab9099c86"
+  },
+  "images-cilium-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "82acceef684f03a33527519c13cb16e587bee4466f4276b97def6ba20afa50f0"
+  },
+  "images-cilium-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "1da7506dae7f1bf4d9fe9b5b9b6f8be3be86346e9731c741d97312fbf007cb76"
+  },
+  "images-cilium-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "d8051096f08c87b89122a10098d53b69cd12ff9d9a1c18845de4bd3c4112e9fa"
+  },
+  "images-cilium-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "af68e29bbdcf50e2bf5c6e61baf8b2f572768379b3078d61458ecb11063d2220"
+  },
+  "images-core-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "e94597c1c91aea6e44fbae1b83311f81421f2d0f83ebf2fee17cd2f1685d0aaf"
+  },
+  "images-core-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "d1f853dceca9c667d5f200f1e26eb1759fbbb1bfae518e8f1ea7de5d6e40ac3e"
+  },
+  "images-core-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "6441911dd26588f5ed29d86a7135a144e762fd810b4585dc2d97288ad97553c0"
+  },
+  "images-core-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "41bad41da37733ccf2873b8d94306aa00578212c131df54a715c1e323f03b0ef"
+  },
+  "images-flannel-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "dc8824d892e7142903bd6b5cd41367e02827272afb81cbccdc9a933e1048dead"
+  },
+  "images-flannel-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "e22eeb26de0492cf713a7c48df947ae5f6b3e1017d28168c644495a7cc2b3b00"
+  },
+  "images-flannel-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "87f8e503251399fd2832b7eb75a554167f6c67a82535564bc32129d177283730"
+  },
+  "images-flannel-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "7c7bf52ebf6cbe10b877b407a86a2f435d5e8246121bd8f3e4f8ebaaa550b71e"
+  },
+  "images-harvester-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "c55124168e2f3a0f8f3f7304c82f837627ebfdec9c01472b569dc97d0546fc29"
+  },
+  "images-harvester-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "581cb09d9f8acc6d83dfe07ea822b0fb1d7d2a917a12b98aa3aa0730fe5943c8"
+  },
+  "images-harvester-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "647a27924c5dff0557540cf35921756edd07f8d5bd2fa525a0f06ea056d31fc6"
+  },
+  "images-harvester-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "458f9cc70fef19d2b27294b9ac71d2a81166edec25455be67eddbc995b9baceb"
+  },
+  "images-multus-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "6187ad2bd870cd34703e62145907985bff67bfc6b6c878da6399d4a1b2a1dfbb"
+  },
+  "images-multus-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "856a3622e66860187188ed7662048ae3a1332bec1fd06784417c0be34cb2fe8c"
+  },
+  "images-multus-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "32e852248536b9a76514725e7f688d54b2161730bd1f6cb92da4dda407ea57e4"
+  },
+  "images-multus-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "83d9d2bb5c4f9ef6468a81d7c1b71e0987c3b7543b289dec8ac7cce61598a923"
+  },
+  "images-traefik-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "b0329bfc9974b5ee100bd2fd78c1179c80b58e77b20037366a70b70502e39c4b"
+  },
+  "images-traefik-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "3f52786ebca9038b346c33d721448fcefd372af40d06a5b21aadca12ae888295"
+  },
+  "images-traefik-linux-arm64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "60395e42d368abd3508e29a1410fafb525d15d458802f730df4d061400e3761a"
+  },
+  "images-traefik-linux-arm64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "b3f78df17a070dffd0a99ec23f5f1ce11d878fa226c9659e8f60b8d4fb110335"
+  },
+  "images-vsphere-linux-amd64-tar-gz": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "a890298fc1652bc70e143cff75fd1989886093a28ba58231f90aec02f054e743"
+  },
+  "images-vsphere-linux-amd64-tar-zst": {
+    "url": "https://github.com/rancher/rke2/releases/download/v1.33.5%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "df84a62568b0ed1c3a764a7b66e929fdaa94724d3b0917d0df68bf0323222363"
+  }
+}
diff --git a/pkgs/applications/networking/cluster/rke2/1_33/versions.nix b/pkgs/applications/networking/cluster/rke2/1_33/versions.nix
new file mode 100644
index 000000000000..c18b101117e4
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_33/versions.nix
@@ -0,0 +1,12 @@
+{
+  rke2Version = "1.33.5+rke2r1";
+  rke2Commit = "d1092839cf08cb901b1d40461b0fa6e7ae6f8fc4";
+  rke2TarballHash = "sha256-u+pSJXcQ2KGs9VNi/ikV7lOVgwOeLBjhS/U3zwHE8ok=";
+  rke2VendorHash = "sha256-UouTBZUve+0dWzJU46rKGfo8BE/pYS/JSP9OsJnGGLM=";
+  k8sImageTag = "v1.33.5-rke2r1-build20250910";
+  etcdVersion = "v3.5.21-k3s1-build20250910";
+  pauseVersion = "3.6";
+  ccmVersion = "v1.33.4-rc1.0.20250814212538-148243c49519-build20250908";
+  dockerizedVersion = "v1.33.5-rke2r1";
+  imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
+}
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 645714cac7ab..91ec86ba707e 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -25,6 +25,16 @@ rec {
     }
   ) extraArgs;
 
+  rke2_1_33 = common (
+    (import ./1_33/versions.nix)
+    // {
+      updateScript = [
+        ./update-script.sh
+        "33"
+      ];
+    }
+  ) extraArgs;
+
   rke2_1_34 = common (
     (import ./1_34/versions.nix)
     // {
@@ -36,6 +46,6 @@ rec {
   ) extraArgs;
 
   # Automatically set by update script
-  rke2_stable = rke2_1_31;
+  rke2_stable = rke2_1_33;
   rke2_latest = rke2_1_34;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a75cedb413a1..df5080318936 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12088,6 +12088,7 @@ with pkgs;
   inherit (callPackage ../applications/networking/cluster/rke2 { })
     rke2_1_31
     rke2_1_32
+    rke2_1_33
     rke2_1_34
     rke2_stable
     rke2_latest
