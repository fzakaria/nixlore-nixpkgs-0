From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pulumi-terraform-bridge: init at 3.135.0
Date: Sat, 21 Mar 2026 15:22:17 +0000
Message-ID: <501970.patch.b247d72ade98@nixpkgs.nixlore.dev>
In-Reply-To: <501970@nixpkgs.nixlore.dev>
References: <501970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501970/commits/b247d72ade98dba8696ea7a62218949b68155499
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pu/pulumi-terraform-bridge/package.nix    | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulumi-terraform-bridge/package.nix

diff --git a/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix b/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix
new file mode 100644
index 000000000000..4e12dde70c66
--- /dev/null
+++ b/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "pulumi-terraform-bridge";
+  version = "3.135.0";
+
+  src = fetchFromGitHub {
+    owner = "pulumi";
+    repo = "pulumi-terraform-bridge";
+    tag = "v${version}";
+    hash = "sha256-MMWNIGQz0Mzs4irSV5AqFpx31Jp+liHthHrMsEb0qnE=";
+  };
+  vendorHash = "sha256-A5JU+TtkYk4Bt5Un+i/EiY1rBcmWOvfIVcYFEyjCPzY=";
+
+  excludedPackages = [
+    "tools/pulumi-hcl-lint" # build errors w/ “main module (...) does not contain package”
+  ];
+
+  checkFlags = [
+    "-skip=^Test(SchemaGeneration|RandomCreate$)"  # require Internet access
+    "-skip=^TestLogReplayProviderWithProgram$"  # segfaults?
+  ];
+
+  meta = {
+    description = "This bridge adapts any Terraform Provider built using the Terraform Plugin SDK for use with Pulumi.";
+    homepage = "https://github.com/pulumi/pulumi-terraform-bridge";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      nicoo
+    ];
+  };
+}
