From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azure-mcp: init at 2.0.0-beta.14
Date: Thu, 29 Jan 2026 20:45:29 +0000
Message-ID: <485128.patch.a5d076438ce4@nixpkgs.nixlore.dev>
In-Reply-To: <485128@nixpkgs.nixlore.dev>
References: <485128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485128/commits/a5d076438ce45dc1d5766853dbf20dd966139182
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/az/azure-mcp/package.nix | 87 +++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/az/azure-mcp/package.nix

diff --git a/pkgs/by-name/az/azure-mcp/package.nix b/pkgs/by-name/az/azure-mcp/package.nix
new file mode 100644
index 000000000000..62fa2967b3c8
--- /dev/null
+++ b/pkgs/by-name/az/azure-mcp/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  azure-cli,
+  makeWrapper,
+}:
+
+let
+  version = "2.0.0-beta.14";
+  srcs = {
+    x86_64-linux = {
+      url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/Azure.Mcp.Server-linux-x64-native.zip";
+      hash = "sha256-sJPLk14fwZqUxvIKhHFQnBJB1KDCLXI+kXrYXdBLXGI=";
+    };
+    aarch64-linux = {
+      url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/Azure.Mcp.Server-linux-arm64.zip";
+      hash = "sha256-1RI0eyNI1UK8JZS562DUXQY0R8BsYlz/zyUP4TRG/KQ=";
+    };
+    x86_64-darwin = {
+      url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/Azure.Mcp.Server-osx-x64.zip";
+      hash = "sha256-jadoNqlQdNqkwnGP0HafrxP5G64cleWyM4ZM3QsLJA8=";
+    };
+    aarch64-darwin = {
+      url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/Azure.Mcp.Server-osx-arm64.zip";
+      hash = "sha256-h3f5iWrqOkc4VmxqFycVZsVV7bwkduWZYkLmacB3w+s=";
+    };
+  };
+  src = fetchzip {
+    inherit (srcs.${stdenv.hostPlatform.system}) url hash;
+    stripRoot = false;
+  };
+in
+stdenv.mkDerivation {
+  pname = "azure-mcp";
+  inherit version src;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir --parents $out/bin $out/share/azure-mcp
+
+    # Install the binary
+    cp --recursive * $out/share/azure-mcp/
+
+    # Create wrapper that adds azure-cli to PATH
+    makeWrapper $out/share/azure-mcp/Azure.Mcp $out/bin/azure-mcp \
+      --prefix PATH : ${lib.makeBinPath [ azure-cli ]}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Model Context Protocol server for Azure services";
+    longDescription = ''
+      The Azure MCP Server implements the Model Context Protocol (MCP)
+      specification to create a seamless connection between AI agents and
+      Azure services. It provides 221+ tools for interacting with Azure
+      resources including storage, compute, databases, and more.
+    '';
+    homepage = "https://github.com/microsoft/mcp";
+    changelog = "https://github.com/microsoft/mcp/blob/main/servers/Azure.Mcp.Server/CHANGELOG.md";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "azure-mcp";
+    maintainers = with lib.maintainers; [ sheeeng ];
+  };
+}
