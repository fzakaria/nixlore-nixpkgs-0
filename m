From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovhcloud-cli: init at 0.5.0
Date: Fri, 03 Oct 2025 19:34:13 +0000
Message-ID: <448312.patch.74728b8b4ef8@nixpkgs.nixlore.dev>
In-Reply-To: <448312@nixpkgs.nixlore.dev>
References: <448312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448312/commits/74728b8b4ef8a902827a61ee7d821aa41588368d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Command Line Interface to manage your OVHcloud services.

https://github.com/ovh/ovhcloud-cli
---
 pkgs/by-name/ov/ovhcloud-cli/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ov/ovhcloud-cli/package.nix

diff --git a/pkgs/by-name/ov/ovhcloud-cli/package.nix b/pkgs/by-name/ov/ovhcloud-cli/package.nix
new file mode 100644
index 000000000000..98bf05847bb5
--- /dev/null
+++ b/pkgs/by-name/ov/ovhcloud-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ovhcloud-cli";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "ovh";
+    repo = "ovhcloud-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vf8z2jOcN76BIS6AamWxrBIVUMxlerd4dNwVxpuxQZg=";
+  };
+
+  vendorHash = "sha256-WNONEceR/cDVloosQ/BMYjPTk9elQ1oTX89lgzENSAI=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ovh/ovhcloud-cli/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  excludedPackages = [ "cmd/docgen" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "ovhcloud version";
+  };
+
+  meta = {
+    homepage = "https://github.com/ovh/ovhcloud-cli";
+    changelog = "https://github.com/ovh/ovhcloud-cli/releases/tag/v${finalAttrs.version}";
+    description = "Command Line Interface to manage your OVHcloud services";
+    mainProgram = "ovhcloud";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.anthonyroussel ];
+  };
+})
