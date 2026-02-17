From: "Evan Hatch" <evan@evanhatch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octelium: init at 0.27.0
Date: Tue, 17 Feb 2026 23:48:36 +0000
Message-ID: <491553.patch.2294c16f65c3@nixpkgs.nixlore.dev>
In-Reply-To: <491553@nixpkgs.nixlore.dev>
References: <491553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491553/commits/2294c16f65c3ef2df1be36b4d447ecc35bd35e20
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  5 ++
 pkgs/by-name/oc/octelium/package.nix | 71 ++++++++++++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/oc/octelium/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 78d533137616..c525a62fad6b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7513,6 +7513,11 @@
     githubId = 1847524;
     name = "Evan Stoll";
   };
+  evanlhatch = {
+    github = "evanlhatch";
+    githubId = 44220750;
+    name = "Evan Hatch";
+  };
   evanrichter = {
     email = "evanjrichter@gmail.com";
     github = "evanrichter";
diff --git a/pkgs/by-name/oc/octelium/package.nix b/pkgs/by-name/oc/octelium/package.nix
new file mode 100644
index 000000000000..eaa70757c1f0
--- /dev/null
+++ b/pkgs/by-name/oc/octelium/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+let
+  pname = "octelium";
+  version = "0.27.0";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "octelium";
+    repo = "octelium";
+    tag = "v${version}";
+    hash = "sha256-O2jgGKuE5Y0WcsreZrgTNkWw94CEK9EfOrND7pwjqBw=";
+  };
+
+  # Use proxyVendor for Go workspace support
+  proxyVendor = true;
+
+  vendorHash = "sha256-7CmpyH8I20AgUeRk8q1Z1HR43I0BTWgQEefDzZ6hgzk=";
+
+  # Build all three CLI tools
+  subPackages = [
+    "client/octelium"
+    "client/octeliumctl"
+    "client/octops"
+  ];
+
+  # Set ldflags to match the Makefile build flags
+  ldflags =
+    let
+      ldflags_path = "github.com/octelium/octelium/pkg/utils/ldflags";
+    in
+    [
+      "-X ${ldflags_path}.GitCommit=${version}"
+      "-X ${ldflags_path}.GitTag=v${version}"
+      "-X ${ldflags_path}.GitBranch=main"
+      "-X ${ldflags_path}.SemVer=v${version}"
+      "-X ${ldflags_path}.ImageRegistry=ghcr.io"
+      "-X ${ldflags_path}.ImageRegistryPrefix=octelium"
+    ];
+
+  meta = {
+    description = "Next-gen FOSS self-hosted unified zero trust secure access platform";
+    longDescription = ''
+      Octelium is a free and open source, self-hosted, unified zero trust secure
+      access platform that can operate as a modern zero-config remote access VPN,
+      a comprehensive Zero Trust Network Access (ZTNA)/BeyondCorp platform, an
+      ngrok/Cloudflare Tunnel alternative, an API gateway, an AI/LLM gateway, a
+      scalable infrastructure for MCP gateways and A2A architectures/meshes, a
+      PaaS-like platform, and a homelab infrastructure.
+
+      This package includes three CLI tools:
+      - octelium: Used by all Users to connect to the Cluster and access its Services
+      - octeliumctl: Used by Cluster managers to manage the Cluster's resources
+      - octops: Used to install, upgrade and uninstall Clusters
+    '';
+    homepage = "https://github.com/octelium/octelium";
+    changelog = "https://github.com/octelium/octelium/releases/tag/v${version}";
+    license = with lib.licenses; [
+      asl20 # Client components
+      agpl3Only # Cluster components (not built here)
+    ];
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    mainProgram = "octelium";
+  };
+}
