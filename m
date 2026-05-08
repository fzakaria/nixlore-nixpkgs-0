From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s_1_36: init at 1.36.0+k3s1
Date: Fri, 08 May 2026 07:46:19 +0000
Message-ID: <517968.patch.f8c890b551bd@nixpkgs.nixlore.dev>
In-Reply-To: <517968@nixpkgs.nixlore.dev>
References: <517968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517968/commits/f8c890b551bdf04367798cf45e400453d88bd1c9
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.36.0%2Bk3s1
---
 .../cluster/k3s/1_36/chart-versions.nix       | 10 +++++++
 .../cluster/k3s/1_36/images-versions.json     | 26 +++++++++++++++++++
 .../networking/cluster/k3s/1_36/versions.nix  | 21 +++++++++++++++
 .../networking/cluster/k3s/default.nix        |  5 ++++
 pkgs/top-level/all-packages.nix               |  1 +
 5 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
 create mode 100644 pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
 create mode 100644 pkgs/applications/networking/cluster/k3s/1_36/versions.nix

diff --git a/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
new file mode 100644
index 000000000000..5ce71b5a5bb6
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
@@ -0,0 +1,10 @@
+{
+  traefik-crd = {
+    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-39.0.701+up39.0.7.tgz";
+    sha256 = "1ii00d4r0lmzwi8n16m2fgi50j0s5cj1bm0jlsi3dbdbpq0savi3";
+  };
+  traefik = {
+    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-39.0.701+up39.0.7.tgz";
+    sha256 = "1ijrh3wr4k6ydcv0ylvy4i3swbj5byam0lkk51khfl9mmz4z8y0r";
+  };
+}
diff --git a/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
new file mode 100644
index 000000000000..e44898e22284
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
@@ -0,0 +1,26 @@
+{
+  "airgap-images-amd64-tar-gz": {
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.0%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "1b6dbb5cebc30c3218a5910a6c0503d2cd9a92a8c494d323c12c181d8d90e525"
+  },
+  "airgap-images-amd64-tar-zst": {
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.0%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "1d98b5f32c85ae41371851e6c14b81bdb8960177b28ccd1deda55c1a05586704"
+  },
+  "airgap-images-arm-tar-gz": {
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.0%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "d7ad1e1cb378e4638a92cee9358390b047adfc4c2d5f8fcb1247903c900255e2"
+  },
+  "airgap-images-arm-tar-zst": {
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.0%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "9880d9f56c5ec9b61714aa27caab365b237f51ec272e27cfc3bfead5ae60eeee"
+  },
+  "airgap-images-arm64-tar-gz": {
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.0%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "2807168a82c3f9657540ac272afa186e6cf360cb068c35e5cad2e9447a8947a1"
+  },
+  "airgap-images-arm64-tar-zst": {
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.0%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "65959cea20b4448096f6cd36e84b567dace2bf14f54c577de90c0b93ca559d2a"
+  }
+}
diff --git a/pkgs/applications/networking/cluster/k3s/1_36/versions.nix b/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
new file mode 100644
index 000000000000..aa02f8d37bba
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
@@ -0,0 +1,21 @@
+{
+  k3sVersion = "1.36.0+k3s1";
+  k3sCommit = "09347304fd829ba8e9378bb16fe20bacba939e27";
+  k3sRepoSha256 = "1qdwqbfngxxzfjcq263lfhrp8khv6mi2a9yw06v0jswh41r42m3c";
+  k3sVendorHash = "sha256-Qli3CgKlUBhc8fwIJVB/89QH/jYXHn2K7y491BEj0Sk=";
+  chartVersions = import ./chart-versions.nix;
+  imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
+  k3sRootVersion = "0.15.0";
+  k3sRootSha256 = "008n8xx7x36y9y4r24hx39xagf1dxbp3pqq2j53s9zkaiqc62hd0";
+  k3sCNIVersion = "1.9.1-k3s1";
+  k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
+  containerdVersion = "2.2.3-k3s1";
+  containerdSha256 = "0fn252icn082822r754i2bqd8rivhvjwkfk031a8g0vvw8rz46vj";
+  containerdPackage = "github.com/k3s-io/containerd/v2";
+  criCtlVersion = "1.36.0-k3s1";
+  flannelVersion = "v0.28.4";
+  flannelPluginVersion = "v1.9.0-flannel1";
+  kubeRouterVersion = "v2.6.3-k3s1";
+  criDockerdVersion = "v0.3.19-k3s5";
+  helmJobVersion = "v0.9.17-build20260422";
+}
diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index d27f9d97ca86..fafe11745677 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -21,4 +21,9 @@ in
   k3s_1_35 = (common (import ./1_35/versions.nix) extraArgs).overrideAttrs {
     patches = [ ./go_runc_require.patch ];
   };
+
+  k3s_1_36 = (common (import ./1_36/versions.nix) extraArgs).overrideAttrs {
+    __structuredAttrs = true;
+    patches = [ ./go_runc_require.patch ];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 947fcf6bc63e..959099afbdee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9641,6 +9641,7 @@ with pkgs;
     k3s_1_33
     k3s_1_34
     k3s_1_35
+    k3s_1_36
     ;
   k3s = k3s_1_35;
 
