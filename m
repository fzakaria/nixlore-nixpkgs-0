From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-discovery: init at 0.3.2
Date: Sun, 22 Nov 2026 02:00:44 +0000
Message-ID: <591559.patch.c54d704f3788@nixpkgs.nixlore.dev>
In-Reply-To: <591559@nixpkgs.nixlore.dev>
References: <591559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591559/commits/c54d704f378863ddefcc159bcc8baafdbb77509b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command-line tool for discovering and documenting MCP Server
capabilities

https://github.com/rust-mcp-stack/mcp-discovery
---
 pkgs/by-name/mc/mcp-discovery/package.nix | 55 +++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-discovery/package.nix

diff --git a/pkgs/by-name/mc/mcp-discovery/package.nix b/pkgs/by-name/mc/mcp-discovery/package.nix
new file mode 100644
index 000000000000..1f29281f8137
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-discovery/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  aws-lc,
+  bzip2,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  xz,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mcp-discovery";
+  version = "0.3.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rust-mcp-stack";
+    repo = "mcp-discovery";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+X3d0SMkwWY99F63OHz3yEFNY17reliHKATONvg+YSc=";
+  };
+
+  cargoHash = "sha256-WARswN01YJbDWzbnAiuTJ50yPcdEYkocyfwXDSJgFpM=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    bzip2
+    xz
+    zstd
+  ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for discovering and documenting MCP Server capabilities";
+    homepage = "https://github.com/rust-mcp-stack/mcp-discovery";
+    changelog = "https://github.com/rust-mcp-stack/mcp-discovery/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "mcp-discovery";
+  };
+})
