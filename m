From: "Filip Myslinski" <filipmyslinski2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cloudfoundryCliPlugins.multiapps: init at 3.12.0
Date: Mon, 12 Oct 2026 14:21:26 +0000
Message-ID: <573214.patch.2316bf3037f3@nixpkgs.nixlore.dev>
In-Reply-To: <573214@nixpkgs.nixlore.dev>
References: <573214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573214/commits/2316bf3037f30431611f38b0a45e9e82cf268a91
X-GitHub-Login: Vo1dSh4d0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cl/cloudfoundry-cli/plugins/default.nix   |  5 +++
 .../cl/cloudfoundry-cli/plugins/multiapps.nix | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudfoundry-cli/plugins/default.nix
 create mode 100644 pkgs/by-name/cl/cloudfoundry-cli/plugins/multiapps.nix

diff --git a/pkgs/by-name/cl/cloudfoundry-cli/plugins/default.nix b/pkgs/by-name/cl/cloudfoundry-cli/plugins/default.nix
new file mode 100644
index 000000000000..38d4a8cfce9c
--- /dev/null
+++ b/pkgs/by-name/cl/cloudfoundry-cli/plugins/default.nix
@@ -0,0 +1,5 @@
+{ callPackage }:
+
+{
+  multiapps = callPackage ./multiapps.nix { };
+}
diff --git a/pkgs/by-name/cl/cloudfoundry-cli/plugins/multiapps.nix b/pkgs/by-name/cl/cloudfoundry-cli/plugins/multiapps.nix
new file mode 100644
index 000000000000..4b52c2213712
--- /dev/null
+++ b/pkgs/by-name/cl/cloudfoundry-cli/plugins/multiapps.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cloudfoundry-cli-plugin-multiapps";
+  version = "3.12.0";
+
+  src = fetchFromGitHub {
+    owner = "cloudfoundry";
+    repo = "multiapps-cli-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tV7lhlbSVzf6ormfRuAxhNUIBI22ApQmDX5XhgQk0ts=";
+  };
+
+  vendorHash = "sha256-ZjeBHq7KYD26ewNC6I6Pf3dpDK6La5bdh4Z5xkLiL1U=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  # tests start local HTTP servers
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Cloud Foundry CLI plugin for deploying and managing multi-target applications (MTA)";
+    homepage = "https://github.com/cloudfoundry/multiapps-cli-plugin";
+    changelog = "https://github.com/cloudfoundry/multiapps-cli-plugin/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ vo1dsh4d0w ];
+    mainProgram = "multiapps-cli-plugin";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31443362e4a6..8584d9615c4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1416,6 +1416,8 @@ with pkgs;
 
   clickgen = with python3Packages; toPythonApplication clickgen;
 
+  cloudfoundryCliPlugins = recurseIntoAttrs (callPackage ../by-name/cl/cloudfoundry-cli/plugins { });
+
   coloredlogs = with python3Packages; toPythonApplication coloredlogs;
 
   czkawka-full = czkawka.wrapper.override {
