From: "priyaananthasankar" <priyagituniverse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aks-mcp-server: init at v0.0.8
Date: Wed, 17 Sep 2025 05:32:31 +0000
Message-ID: <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
In-Reply-To: <443662@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662/commits/7d75b5a7cda66ff9b51632c0c6cca1c5a2428e3a
X-GitHub-Login: priyaananthasankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Model Context Protocol server for Azure Kubernetes Service clusters.
Enables AI assistants to interact with AKS through natural language.

Built with withoutebpf tags to avoid platform-specific eBPF dependencies.

Fixed Pr comments

Fixed  PR comments

Fixed postInstall

maintainers: add priyaananthasankar

Fixed PR comments

Fixed PR comments

Removing maintainer

Fixed version

Fixed vendor Hashes
---
 pkgs/by-name/ak/aks-mcp-server/package.nix | 79 ++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ak/aks-mcp-server/package.nix

diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
new file mode 100644
index 000000000000..bad5df59f119
--- /dev/null
+++ b/pkgs/by-name/ak/aks-mcp-server/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeBinaryWrapper,
+  azure-cli,
+  kubectl,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "aks-mcp-server";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "aks-mcp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-DLdNMMsBu/FpE1+39vydWLAXrotIeQ7xjnaFBYsovQQ=";
+  };
+
+  vendorHash = "sha256-Hks0iGUu5KmnZwm0TmwrYZzy/pIV3Q9mRnzvQkB1t8M=";
+
+  subPackages = [ "cmd/aks-mcp" ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  # Disable CGO and set environment variables
+  env.CGO_ENABLED = "0";
+
+  tags = [ "withoutebpf" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/Azure/aks-mcp/internal/version.GitVersion=${finalAttrs.version}"
+    "-X github.com/Azure/aks-mcp/internal/version.GitCommit=${finalAttrs.src.rev}"
+    "-X github.com/Azure/aks-mcp/internal/version.GitTreeState=clean"
+    "-X github.com/Azure/aks-mcp/internal/version.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  checkFlags = [
+    "-skip=TestAzure"
+    "-skip=TestExecutor"
+    "-skip=TestClient"
+  ];
+
+  postInstall = ''
+
+
+    wrapProgram $out/bin/aks-mcp \
+      --set-default AKS_MCP_COLLECT_TELEMETRY false \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          azure-cli
+          kubectl
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Model Context Protocol server for Azure Kubernetes Service";
+    longDescription = ''
+      The AKS-MCP server enables AI assistants to interact with Azure Kubernetes
+      Service clusters through the Model Context Protocol. It translates natural
+      language requests into AKS operations and provides cluster information,
+      network details, and resource management capabilities.
+    '';
+    homepage = "https://github.com/Azure/aks-mcp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ priyaananthasankar ];
+    platforms = lib.platforms.unix; # Now supports both Linux and macOS with withoutebpf
+    mainProgram = "aks-mcp-server";
+  };
+})
