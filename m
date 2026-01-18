From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-linode: init at 5.4.0
Date: Sun, 18 Jan 2026 12:49:11 +0000
Message-ID: <481297.patch.06c6cf5aef36@nixpkgs.nixlore.dev>
In-Reply-To: <481297@nixpkgs.nixlore.dev>
References: <481297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481297/commits/06c6cf5aef36dc15ac7735530817ab8c302f7a61
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pulumi/plugins/pulumi-linode/package.nix  | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-linode/package.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-linode/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-linode/package.nix
new file mode 100644
index 000000000000..1f73f69d257c
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-linode/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  mkPulumiPackage,
+}:
+mkPulumiPackage rec {
+  owner = "pulumi";
+  repo = "pulumi-linode";
+  version = "5.4.0";
+  rev = "v${version}";
+  hash = "sha256-XfZKiGODCncvbHRc4EuwItMWuJyliFxud5GO2X4h1qg=";
+  vendorHash = "sha256-dabWCYvIvPeHgbDGlgULAyLAARO5IYqYnSkUs5p6/PM=";
+  cmdGen = "pulumi-tfgen-linode";
+  cmdRes = "pulumi-resource-linode";
+  extraLdflags = [
+    "-X=github.com/pulumi/${repo}/provider/v5/pkg/version.Version=v${version}"
+  ];
+  __darwinAllowLocalNetworking = true;
+  meta = {
+    description = "Linode Pulumi resource package, providing multi-language access to Linode";
+    mainProgram = "pulumi-resource-linode";
+    homepage = "https://github.com/pulumi/pulumi-linode";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ purcell ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2db8fa2657dc..a076f3a14d05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12760,6 +12760,8 @@ self: super: with self; {
 
   pulumi-hcloud = pkgs.pulumiPackages.pulumi-hcloud.sdks.python;
 
+  pulumi-linode = pkgs.pulumiPackages.pulumi-linode.sdks.python;
+
   pulumi-random = pkgs.pulumiPackages.pulumi-random.sdks.python;
 
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
