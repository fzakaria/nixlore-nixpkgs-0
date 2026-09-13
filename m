From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openbaoPlugins: init
Date: Sun, 13 Sep 2026 19:38:11 +0000
Message-ID: <562994.patch.8e42bbf260dc@nixpkgs.nixlore.dev>
In-Reply-To: <562994@nixpkgs.nixlore.dev>
References: <562994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562994/commits/8e42bbf260dc430aa67cca1a5acc3e9069ff41fa
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-1
---
 pkgs/by-name/op/openbao/plugins.nix           | 83 +++++++++++++++++++
 .../op/openbao/plugins/auth-aws/package.nix   | 29 +++++++
 .../op/openbao/plugins/auth-azure/package.nix | 29 +++++++
 .../op/openbao/plugins/auth-gcp/package.nix   | 29 +++++++
 .../openbao/plugins/auth-github/package.nix   | 29 +++++++
 .../plugins/database-mongodb/package.nix      | 26 ++++++
 .../openbao/plugins/kms-alicloud/package.nix  | 26 ++++++
 .../op/openbao/plugins/kms-aws/package.nix    | 26 ++++++
 .../op/openbao/plugins/kms-azure/package.nix  | 26 ++++++
 .../op/openbao/plugins/kms-gcp/package.nix    | 26 ++++++
 .../op/openbao/plugins/kms-oci/package.nix    | 26 ++++++
 .../openbao/plugins/kms-ovhcloud/package.nix  | 26 ++++++
 .../op/openbao/plugins/kms-pkcs11/package.nix | 26 ++++++
 .../plugins/kms-tcloudpublic/package.nix      | 26 ++++++
 .../openbao/plugins/secrets-aws/package.nix   | 26 ++++++
 .../openbao/plugins/secrets-azure/package.nix | 29 +++++++
 .../plugins/secrets-consul/package.nix        | 26 ++++++
 .../openbao/plugins/secrets-gcp/package.nix   | 26 ++++++
 .../plugins/secrets-gcpkms/package.nix        | 29 +++++++
 .../plugins/secrets-gitlab/package.nix        | 44 ++++++++++
 .../openbao/plugins/secrets-nomad/package.nix | 26 ++++++
 .../plugins/secrets-oauthapp/package.nix      | 43 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 23 files changed, 684 insertions(+)
 create mode 100644 pkgs/by-name/op/openbao/plugins.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/auth-aws/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/auth-azure/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/auth-github/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/database-mongodb/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/kms-alicloud/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/kms-aws/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/kms-azure/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/kms-gcp/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/kms-oci/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/kms-ovhcloud/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/kms-tcloudpublic/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/secrets-consul/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/secrets-gcp/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/secrets-gitlab/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/secrets-nomad/package.nix
 create mode 100644 pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix

diff --git a/pkgs/by-name/op/openbao/plugins.nix b/pkgs/by-name/op/openbao/plugins.nix
new file mode 100644
index 000000000000..493d4c458e48
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  callPackage,
+  newScope,
+  buildGo127Module,
+  nix-update-script,
+  nixosTests,
+}:
+
+let
+  # Builder for plugins from https://github.com/openbao/openbao-plugins.
+  mkOpenbaoPlugin = lib.extendMkDerivation {
+    constructDrv = buildGo127Module;
+
+    excludeDrvArgNames = [
+      "plugin"
+      "pluginType"
+      "pluginName"
+    ];
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        plugin,
+        # Type and name of the `plugin "<type>" "<name>"` config stanza.
+        pluginType,
+        pluginName,
+        ldflags ? [ ],
+        postInstall ? "",
+        passthru ? { },
+        meta ? { },
+        ...
+      }:
+      let
+        path = lib.replaceStrings [ "-" ] [ "/" ] plugin;
+      in
+      {
+        pname = "openbao-plugin-${plugin}";
+
+        proxyVendor = true;
+
+        subPackages = [ "${path}/cmd" ];
+
+        ldflags = ldflags ++ [
+          "-s"
+          "-X github.com/openbao/openbao-plugins/${path}.pluginVersion=v${finalAttrs.version}"
+        ];
+
+        postInstall = postInstall + ''
+          mv $out/bin/cmd $out/bin/${finalAttrs.pname}
+        '';
+
+        passthru = {
+          inherit pluginType pluginName;
+
+          tests = { inherit (nixosTests) openbao; };
+
+          updateScript = nix-update-script {
+            extraArgs = [
+              "--use-github-releases"
+              "--version-regex"
+              "${plugin}-v(.*)"
+            ];
+          };
+        }
+        // passthru;
+
+        meta = {
+          homepage = "https://github.com/openbao/openbao-plugins";
+          changelog = "https://github.com/openbao/openbao-plugins/releases/tag/${finalAttrs.src.tag}";
+          license = lib.licenses.mpl20;
+          mainProgram = finalAttrs.pname;
+        }
+        // meta;
+      };
+  };
+in
+
+lib.packagesFromDirectoryRecursive {
+  inherit callPackage;
+  newScope = scope: newScope ({ inherit mkOpenbaoPlugin; } // scope);
+  directory = ./plugins;
+}
diff --git a/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix b/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix
new file mode 100644
index 000000000000..25d4df3bc0c1
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "auth-aws";
+  pluginType = "auth";
+  pluginName = "aws";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "auth-aws-v${finalAttrs.version}";
+    hash = "sha256-tPHFsVNqeIfJj1xXE8B2rKHcp8AnbLMBJSEoeA18VTM=";
+    # The vendored tree has paths that only differ in case, which
+    # collide on case-insensitive filesystems.
+    postFetch = "rm -rf $out/vendor";
+  };
+
+  vendorHash = "sha256-0ekXPHzwzvTjp9Wpb7SfjDF69Vgi7HVaW0boXCAYrWM=";
+
+  meta = {
+    description = "OpenBao auth plugin to authenticate using AWS IAM credentials";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix b/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix
new file mode 100644
index 000000000000..eb7ee64b923c
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "auth-azure";
+  pluginType = "auth";
+  pluginName = "azure";
+  version = "0.23.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "auth-azure-v${finalAttrs.version}";
+    hash = "sha256-TSNCoV3jkMA/ArpG4wWsl8/qv7kFRArip6soHIfrTu0=";
+    # The vendored tree has paths that only differ in case, which
+    # collide on case-insensitive filesystems.
+    postFetch = "rm -rf $out/vendor";
+  };
+
+  vendorHash = "sha256-O9+a+th8AyMuWR+mk3sAu+Dowx+UVBYrPdzjO75ZIMk=";
+
+  meta = {
+    description = "OpenBao auth plugin to authenticate using Microsoft Azure credentials";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix b/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix
new file mode 100644
index 000000000000..d9b261dfb0fc
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "auth-gcp";
+  pluginType = "auth";
+  pluginName = "gcp";
+  version = "0.22.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "auth-gcp-v${finalAttrs.version}";
+    hash = "sha256-TSNCoV3jkMA/ArpG4wWsl8/qv7kFRArip6soHIfrTu0=";
+    # The vendored tree has paths that only differ in case, which
+    # collide on case-insensitive filesystems.
+    postFetch = "rm -rf $out/vendor";
+  };
+
+  vendorHash = "sha256-O9+a+th8AyMuWR+mk3sAu+Dowx+UVBYrPdzjO75ZIMk=";
+
+  meta = {
+    description = "OpenBao auth plugin to authenticate using Google Cloud Platform credentials";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/auth-github/package.nix b/pkgs/by-name/op/openbao/plugins/auth-github/package.nix
new file mode 100644
index 000000000000..d2ed6ad64d24
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/auth-github/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "auth-github";
+  pluginType = "auth";
+  pluginName = "github";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "auth-github-v${finalAttrs.version}";
+    hash = "sha256-/1xK+hRkXVtJPpW/Pt4wymxM7Zomtz5h8IxKoASCZVM=";
+    # The vendored tree has paths that only differ in case, which
+    # collide on case-insensitive filesystems.
+    postFetch = "rm -rf $out/vendor";
+  };
+
+  vendorHash = "sha256-+3bNB7Vk4kMili03MOSS536OezxmM5GRL/NhccI9F1k=";
+
+  meta = {
+    description = "OpenBao auth plugin to authenticate using GitHub credentials";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/database-mongodb/package.nix b/pkgs/by-name/op/openbao/plugins/database-mongodb/package.nix
new file mode 100644
index 000000000000..7f8c8abb3c12
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/database-mongodb/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "database-mongodb";
+  pluginType = "database";
+  pluginName = "mongodb-database-plugin";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "database-mongodb-v${finalAttrs.version}";
+    hash = "sha256-vsYNbdw5NI5upYjEomFwPyVyk8GkPY6aTxdjL3/AGD4=";
+  };
+
+  vendorHash = "sha256-VzYdX3uV884+q+QpS6O3GIh8DhplF787RE2+2KWsOCs=";
+
+  meta = {
+    description = "OpenBao database plugin to generate MongoDB database credentials";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/kms-alicloud/package.nix b/pkgs/by-name/op/openbao/plugins/kms-alicloud/package.nix
new file mode 100644
index 000000000000..11a8f586b795
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/kms-alicloud/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "kms-alicloud";
+  pluginType = "kms";
+  pluginName = "alicloudkms";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "kms-alicloud-v${finalAttrs.version}";
+    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+  };
+
+  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+
+  meta = {
+    description = "OpenBao KMS plugin for Auto Unseal via AliCloud";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/kms-aws/package.nix b/pkgs/by-name/op/openbao/plugins/kms-aws/package.nix
new file mode 100644
index 000000000000..0e1aa97782ca
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/kms-aws/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "kms-aws";
+  pluginType = "kms";
+  pluginName = "awskms";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "kms-aws-v${finalAttrs.version}";
+    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+  };
+
+  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+
+  meta = {
+    description = "OpenBao KMS plugin for Auto Unseal via AWS";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/kms-azure/package.nix b/pkgs/by-name/op/openbao/plugins/kms-azure/package.nix
new file mode 100644
index 000000000000..6f48be4acf98
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/kms-azure/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "kms-azure";
+  pluginType = "kms";
+  pluginName = "azurekeyvault";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "kms-azure-v${finalAttrs.version}";
+    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+  };
+
+  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+
+  meta = {
+    description = "OpenBao KMS plugin for Auto Unseal via Azure";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/kms-gcp/package.nix b/pkgs/by-name/op/openbao/plugins/kms-gcp/package.nix
new file mode 100644
index 000000000000..95a1d806b0b1
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/kms-gcp/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "kms-gcp";
+  pluginType = "kms";
+  pluginName = "gcpckms";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "kms-gcp-v${finalAttrs.version}";
+    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+  };
+
+  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+
+  meta = {
+    description = "OpenBao KMS plugin for Auto Unseal via Google Cloud";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/kms-oci/package.nix b/pkgs/by-name/op/openbao/plugins/kms-oci/package.nix
new file mode 100644
index 000000000000..5d975061768a
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/kms-oci/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "kms-oci";
+  pluginType = "kms";
+  pluginName = "ocikms";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "kms-oci-v${finalAttrs.version}";
+    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+  };
+
+  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+
+  meta = {
+    description = "OpenBao KMS plugin for Auto Unseal via Oracle Cloud";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/kms-ovhcloud/package.nix b/pkgs/by-name/op/openbao/plugins/kms-ovhcloud/package.nix
new file mode 100644
index 000000000000..0f7b2419e068
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/kms-ovhcloud/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "kms-ovhcloud";
+  pluginType = "kms";
+  pluginName = "ovhcloud";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "kms-ovhcloud-v${finalAttrs.version}";
+    hash = "sha256-6llY6SBKljQfmiYN+GxZ3aRgdSTW2PLMwviIJcnYZrw=";
+  };
+
+  vendorHash = "sha256-VzYdX3uV884+q+QpS6O3GIh8DhplF787RE2+2KWsOCs=";
+
+  meta = {
+    description = "OpenBao KMS plugin for Auto Unseal via OVHcloud";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix b/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
new file mode 100644
index 000000000000..b17d35848c94
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "kms-pkcs11";
+  pluginType = "kms";
+  pluginName = "pkcs11";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "kms-pkcs11-v${finalAttrs.version}";
+    hash = "sha256-tHVSxxCRWyFlYsFpwnfPBhjkOw9unCDI+oQv6x1gqgU=";
+  };
+
+  vendorHash = "sha256-CQoqb0IGOliRNOqjE/I2rmMcx3h02fGaWFUJaUzzDcE=";
+
+  meta = {
+    description = "OpenBao KMS plugin for Auto Unseal and External Keys via PKCS#11";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/kms-tcloudpublic/package.nix b/pkgs/by-name/op/openbao/plugins/kms-tcloudpublic/package.nix
new file mode 100644
index 000000000000..1806670c9827
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/kms-tcloudpublic/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "kms-tcloudpublic";
+  pluginType = "kms";
+  pluginName = "tcloudpublic";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "kms-tcloudpublic-v${finalAttrs.version}";
+    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+  };
+
+  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+
+  meta = {
+    description = "OpenBao KMS plugin for Auto Unseal via T Cloud Public";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix
new file mode 100644
index 000000000000..f218f61cc36d
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "secrets-aws";
+  pluginType = "secret";
+  pluginName = "aws";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "secrets-aws-v${finalAttrs.version}";
+    hash = "sha256-hj1Q03GxEw9rQERx0Y8zEKMbnLJD0pkvyGzB8Jh+uUQ=";
+  };
+
+  vendorHash = "sha256-VzYdX3uV884+q+QpS6O3GIh8DhplF787RE2+2KWsOCs=";
+
+  meta = {
+    description = "OpenBao secrets plugin to generate AWS access credentials based on IAM policies";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix
new file mode 100644
index 000000000000..62108bd87da3
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "secrets-azure";
+  pluginType = "secret";
+  pluginName = "azure";
+  version = "0.23.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "secrets-azure-v${finalAttrs.version}";
+    hash = "sha256-TSNCoV3jkMA/ArpG4wWsl8/qv7kFRArip6soHIfrTu0=";
+    # The vendored tree has paths that only differ in case, which
+    # collide on case-insensitive filesystems.
+    postFetch = "rm -rf $out/vendor";
+  };
+
+  vendorHash = "sha256-O9+a+th8AyMuWR+mk3sAu+Dowx+UVBYrPdzjO75ZIMk=";
+
+  meta = {
+    description = "OpenBao secrets plugin to generate Azure service principals with role and group assignments";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-consul/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-consul/package.nix
new file mode 100644
index 000000000000..6afbd6fa6231
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/secrets-consul/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "secrets-consul";
+  pluginType = "secret";
+  pluginName = "consul";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "secrets-consul-v${finalAttrs.version}";
+    hash = "sha256-4tmwAeMCOswUwip5eESgbU1duKf5lRcM2Y4Bn1oSGF0=";
+  };
+
+  vendorHash = "sha256-eR4f+T5zDxpLp5oPqfKe8QUe2w9T0zM3E0vOQIRhsm8=";
+
+  meta = {
+    description = "OpenBao secrets plugin to generate Consul ACL tokens";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-gcp/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-gcp/package.nix
new file mode 100644
index 000000000000..3315855b2137
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/secrets-gcp/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "secrets-gcp";
+  pluginType = "secret";
+  pluginName = "gcp";
+  version = "0.23.1";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "secrets-gcp-v${finalAttrs.version}";
+    hash = "sha256-4tmwAeMCOswUwip5eESgbU1duKf5lRcM2Y4Bn1oSGF0=";
+  };
+
+  vendorHash = "sha256-eR4f+T5zDxpLp5oPqfKe8QUe2w9T0zM3E0vOQIRhsm8=";
+
+  meta = {
+    description = "OpenBao secrets plugin to generate GCP service account keys and OAuth tokens based on IAM policies";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix
new file mode 100644
index 000000000000..25a793cf9f50
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "secrets-gcpkms";
+  pluginType = "secret";
+  pluginName = "gcpkms";
+  version = "0.21.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "secrets-gcpkms-v${finalAttrs.version}";
+    hash = "sha256-TSNCoV3jkMA/ArpG4wWsl8/qv7kFRArip6soHIfrTu0=";
+    # The vendored tree has paths that only differ in case, which
+    # collide on case-insensitive filesystems.
+    postFetch = "rm -rf $out/vendor";
+  };
+
+  vendorHash = "sha256-O9+a+th8AyMuWR+mk3sAu+Dowx+UVBYrPdzjO75ZIMk=";
+
+  meta = {
+    description = "OpenBao secrets plugin to encrypt data and manage keys via GCP KMS";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-gitlab/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-gitlab/package.nix
new file mode 100644
index 000000000000..dfd8d1dcbf34
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/secrets-gitlab/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "vault-plugin-secrets-gitlab";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "ilijamt";
+    repo = "vault-plugin-secrets-gitlab";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5amQWZn84Ol108hJIhVMA4pNwIsaoS+zSLl4KcsIVDo=";
+  };
+
+  vendorHash = "sha256-r8lT0hW/S1/QBHM3Lt7ZqUNrc/MGaO3OZOqbPMXlWf4=";
+
+  subPackages = [ "cmd/vault-plugin-secrets-gitlab" ];
+
+  ldflags = [
+    "-s"
+    "-X github.com/ilijamt/vault-plugin-secrets-gitlab.Version=v${finalAttrs.version}"
+  ];
+
+  passthru = {
+    pluginType = "secret";
+    pluginName = "gitlab";
+    tests = { inherit (nixosTests) openbao; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "OpenBao secrets plugin for GitLab access tokens";
+    homepage = "https://github.com/ilijamt/vault-plugin-secrets-gitlab";
+    changelog = "https://github.com/ilijamt/vault-plugin-secrets-gitlab/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "vault-plugin-secrets-gitlab";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-nomad/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-nomad/package.nix
new file mode 100644
index 000000000000..3dd615d4a224
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/secrets-nomad/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkOpenbaoPlugin,
+}:
+
+mkOpenbaoPlugin (finalAttrs: {
+  plugin = "secrets-nomad";
+  pluginType = "secret";
+  pluginName = "nomad";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugins";
+    tag = "secrets-nomad-v${finalAttrs.version}";
+    hash = "sha256-4tmwAeMCOswUwip5eESgbU1duKf5lRcM2Y4Bn1oSGF0=";
+  };
+
+  vendorHash = "sha256-eR4f+T5zDxpLp5oPqfKe8QUe2w9T0zM3E0vOQIRhsm8=";
+
+  meta = {
+    description = "OpenBao secrets plugin to generate Nomad ACL tokens";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
new file mode 100644
index 000000000000..a199dcfef33d
--- /dev/null
+++ b/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "openbao-plugin-secrets-oauthapp";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "openbao";
+    repo = "openbao-plugin-secrets-oauthapp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tgHdZikhl77qlb7br92LofBXBkdAKYZZ4syMUnCsKsM=";
+  };
+
+  vendorHash = "sha256-AVgAWUVXGl3evrSchNxh3x6T1I1UcNQmiQ/V+EW7jUM=";
+
+  subPackages = [ "cmd/openbao-plugin-secrets-oauthapp" ];
+
+  ldflags = [
+    "-s"
+  ];
+
+  passthru = {
+    pluginType = "secret";
+    pluginName = "oauthapp";
+    tests = { inherit (nixosTests) openbao; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "OpenBao secrets plugin for OAuth 2.0 supporting a variety of grant types";
+    homepage = "https://github.com/openbao/openbao-plugin-secrets-oauthapp";
+    changelog = "https://github.com/openbao/openbao-plugin-secrets-oauthapp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "openbao-plugin-secrets-oauthapp";
+    maintainers = with lib.maintainers; [ kranzes ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16da8d14a411..da0142d2cbfe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2553,6 +2553,8 @@ with pkgs;
 
   ophcrack-cli = ophcrack.override { enableGui = false; };
 
+  openbaoPlugins = callPackage ../by-name/op/openbao/plugins.nix { };
+
   openntpd_nixos = openntpd.override {
     privsepUser = "ntp";
     privsepPath = "/var/empty";
