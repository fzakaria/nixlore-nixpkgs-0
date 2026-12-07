From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] k3s_1_34: drop
Date: Mon, 07 Dec 2026 09:07:51 +0000
Message-ID: <598663.patch.27413b45bfde@nixpkgs.nixlore.dev>
In-Reply-To: <598663@nixpkgs.nixlore.dev>
References: <598663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598663/commits/27413b45bfdeda759593e8e9ebdd107fe56ee1ec
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL: https://kubernetes.io/releases/1.34/
---
 .../cluster/k3s/1_34/chart-versions.nix       | 10 -------
 .../cluster/k3s/1_34/images-versions.json     | 26 -------------------
 .../networking/cluster/k3s/1_34/versions.nix  | 21 ---------------
 .../networking/cluster/k3s/default.nix        |  1 -
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  1 -
 6 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/k3s/1_34/chart-versions.nix
 delete mode 100644 pkgs/applications/networking/cluster/k3s/1_34/images-versions.json
 delete mode 100644 pkgs/applications/networking/cluster/k3s/1_34/versions.nix

diff --git a/pkgs/applications/networking/cluster/k3s/1_34/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_34/chart-versions.nix
deleted file mode 100644
index 9e8a7186e97d..000000000000
--- a/pkgs/applications/networking/cluster/k3s/1_34/chart-versions.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  traefik-crd = {
-    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.7+up40.1.0.tgz";
-    sha256 = "0h5h40a8qiahvnpf2fcanw6nhcb5riry3p5ml0xwgcvvymxh0i0f";
-  };
-  traefik = {
-    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.7+up40.1.0.tgz";
-    sha256 = "1r2s2hlck84hfp7bvnyg96qivljm1cghnafyj5a4g275n9fk6m46";
-  };
-}
diff --git a/pkgs/applications/networking/cluster/k3s/1_34/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_34/images-versions.json
deleted file mode 100644
index 44300c9e0c0a..000000000000
--- a/pkgs/applications/networking/cluster/k3s/1_34/images-versions.json
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "365e6023502218c85e406a547109096c1c5f7bacd68318d3a6e1647feb9c6a94"
-  },
-  "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "c10a9f07c357cfc41488f29c15872621ac8664c9864b3d1148a10155c9a1c2ff"
-  },
-  "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "e39e9f87d159bd5af4fc823f19cf7115561504036cc2cac3493844061ed7efd5"
-  },
-  "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "d79880c7ce650238fe937ce8de1e5787e02fb8c326f4120d22a71faed2ba0e1d"
-  },
-  "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "802d61dbb16cd8828b5f3be4f66c26ce29eec3dd852a6c8038f0b46b65d40034"
-  },
-  "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.34.13%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "ca384f1a77aa83024bd82ad26fa4774971adb038e656a3b5b9af926be445a442"
-  }
-}
diff --git a/pkgs/applications/networking/cluster/k3s/1_34/versions.nix b/pkgs/applications/networking/cluster/k3s/1_34/versions.nix
deleted file mode 100644
index 8a8d549318c6..000000000000
--- a/pkgs/applications/networking/cluster/k3s/1_34/versions.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  k3sVersion = "1.34.13+k3s1";
-  k3sCommit = "b3bd2818fe9d5bee0f257143af6cf41337f21b7b";
-  k3sRepoSha256 = "1xh1l3mqgib5hlhxnq6ppphlamfq6zsqnasb3yyfl20cjcs13s8g";
-  k3sVendorHash = "sha256-JOtoOu30BJK8Ed6FEOZqkxSRfGo+FHUNH5qnQbe13/M=";
-  chartVersions = import ./chart-versions.nix;
-  imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.3";
-  k3sRootSha256 = "0w1di4wgcqfnphriq9ln9552z8gmlz5f5lzxipgxqwdzqhqb4fcr";
-  k3sCNIVersion = "1.9.1-k3s1";
-  k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
-  containerdVersion = "2.2.10-k3s1";
-  containerdSha256 = "03dilymayij81zl6il9hibhyfm56xlx0sxdqjy1r1lanyi6p85yc";
-  containerdPackage = "github.com/k3s-io/containerd/v2";
-  criCtlVersion = "1.34.0-k3s2";
-  flannelVersion = "v0.28.10";
-  flannelPluginVersion = "v1.9.0-flannel1";
-  kubeRouterVersion = "v2.11.1-k3s2";
-  criDockerdVersion = "v0.3.19-k3s3";
-  helmJobVersion = "v0.13.3-build20261021";
-}
diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index ea201b770d30..4018138bcd4c 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -12,7 +12,6 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 in
 {
-  k3s_1_34 = forVersions ./1_34/versions.nix;
   k3s_1_35 = forVersions ./1_35/versions.nix;
   k3s_1_36 = forVersions ./1_36/versions.nix;
   k3s_1_37 = forVersions ./1_37/versions.nix;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 262573c543da..08d00b0b3172 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1377,6 +1377,7 @@ mapAliases {
   k3s_1_31 = throw "'k3s_1_31' has been removed from nixpkgs as it has reached end of life"; # Added 2025-12-08
   k3s_1_32 = throw "'k3s_1_32' has been removed from nixpkgs as it has reached end of life"; # Added 2026-03-31
   k3s_1_33 = throw "'k3s_1_33' has been removed from nixpkgs as it has reached end of life"; # Added 2026-08-30
+  k3s_1_34 = throw "'k3s_1_34' has been removed from nixpkgs as it has reached end of life"; # Added 2026-12-06
   k4dirstat = throw "'k4dirstat' has been removed due to outdated KF5 dependencies; consider using 'qdirstat' instead."; # Added 2026-05-01
   kaffeine = throw "'kaffeine' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   kak-lsp = throw "'kak-lsp' has been renamed to/replaced by 'kakoune-lsp'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15a349229925..bf730516a607 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8049,7 +8049,6 @@ with pkgs;
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
   inherit (callPackage ../applications/networking/cluster/k3s { })
-    k3s_1_34
     k3s_1_35
     k3s_1_36
     k3s_1_37
