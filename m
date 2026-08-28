From: "Srylax" <71783705+Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] step-agent: add custom update script
Date: Fri, 28 Aug 2026 14:53:34 +0000
Message-ID: <557417.patch.75165b3364f5@nixpkgs.nixlore.dev>
In-Reply-To: <557417@nixpkgs.nixlore.dev>
References: <557417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557417/commits/75165b3364f54b99c4e2d2800b2716ab03180952
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-agent/package.nix | 7 +++----
 pkgs/by-name/st/step-agent/update.sh   | 9 +++++++++
 2 files changed, 12 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/st/step-agent/update.sh

diff --git a/pkgs/by-name/st/step-agent/package.nix b/pkgs/by-name/st/step-agent/package.nix
index bf9570b18b97..b61f24cf84b7 100644
--- a/pkgs/by-name/st/step-agent/package.nix
+++ b/pkgs/by-name/st/step-agent/package.nix
@@ -10,19 +10,18 @@
   polkit,
   tpm2-openssl,
   tpm2-tss,
-  nix-update-script,
 }:
 let
   version = "0.67.3";
 
   srcs = {
     x86_64-linux = fetchurl {
-      url = "https://github.com/smallstep/step-agent-plugin/releases/download/v${version}/step-agent_${version}_linux_amd64.tar.gz";
+      url = "https://packages.smallstep.com/stable/step-agent/linux/${version}/step-agent_${version}_linux_amd64.tar.gz";
       sha256 = "sha256-sTZ6dNjyRwCWHWROUKCpq1rb8n9lT0cGOUOUpui9NJM=";
     };
 
     aarch64-linux = fetchurl {
-      url = "https://github.com/smallstep/step-agent-plugin/releases/download/v${version}/step-agent_${version}_linux_arm64.tar.gz";
+      url = "https://packages.smallstep.com/stable/step-agent/linux/${version}/step-agent_${version}_linux_arm64.tar.gz";
       sha256 = "sha256-0Vefuc+Xnx8x6Gu+WuS4zTHDIMepY593uFi3JKD+hrk=";
     };
   };
@@ -58,7 +57,7 @@ stdenvNoCC.mkDerivation {
     }
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "step-agent is an automated certificate management agent plugin for step-cli";
diff --git a/pkgs/by-name/st/step-agent/update.sh b/pkgs/by-name/st/step-agent/update.sh
new file mode 100644
index 000000000000..8f38c08b64df
--- /dev/null
+++ b/pkgs/by-name/st/step-agent/update.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl nix-update jq
+set -euo pipefail
+
+new_version=$(curl -sSfL  https://packages.smallstep.com/stable/step-agent/index.json | jq -r '.latest_per_platform.linux')
+
+
+nix-update step-agent --version "$new_version" --system x86_64-linux
+nix-update step-agent --version skip --system aarch64-linux
