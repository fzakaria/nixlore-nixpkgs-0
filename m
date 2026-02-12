From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi.pkgs.pulumi-kubernetes: init at 4.25.0
Date: Thu, 12 Feb 2026 19:39:24 +0000
Message-ID: <489894.patch.9ba30af01e0f@nixpkgs.nixlore.dev>
In-Reply-To: <489894@nixpkgs.nixlore.dev>
References: <489894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489894/commits/9ba30af01e0f3a509499a8d6d501b1eee119f47f
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/pulumi-kubernetes/package.nix     | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulumi/plugins/pulumi-kubernetes/package.nix

diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-kubernetes/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-kubernetes/package.nix
new file mode 100644
index 000000000000..03a932ed82c0
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-kubernetes/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  mkPulumiPackage,
+  python3Packages,
+}:
+mkPulumiPackage rec {
+  owner = "pulumi";
+  repo = "pulumi-kubernetes";
+  version = "4.25.0";
+  rev = "v${version}";
+  hash = "sha256-CkNTMeiiM8Q4eIEugmid7IKVHplhOAg8YaANSEFodxE=";
+  vendorHash = "sha256-L4kJ+oKciJO0B05rcs4lbKpcINxC3gmvR0lC+LdSNeo=";
+  cmdGen = "pulumi-gen-kubernetes";
+  cmdRes = "pulumi-resource-kubernetes";
+  extraLdflags = [
+    "-X=github.com/pulumi/${repo}/provider/pkg/version.Version=${version}"
+  ];
+  pythonArgs.dependencies = with python3Packages; [
+    requests
+  ];
+  meta = {
+    description = "Kubernetes resource package, for the Pulumi infrastructure-as-code toolchain";
+    mainProgram = "pulumi-resource-kubernetes";
+    homepage = "https://www.pulumi.com/docs/reference/clouds/kubernetes/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nicoo ];
+  };
+}
