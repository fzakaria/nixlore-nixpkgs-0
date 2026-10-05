From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] buzz-dev-mcp: init at 0.5.28
Date: Mon, 05 Oct 2026 15:36:51 +0000
Message-ID: <570552.patch.44ffccb53fa4@nixpkgs.nixlore.dev>
In-Reply-To: <570552@nixpkgs.nixlore.dev>
References: <570552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570552/commits/44ffccb53fa4bc608140f5feb9be42fa8e0bf3fe
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bu/buzz-dev-mcp/package.nix | 71 ++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/bu/buzz-dev-mcp/package.nix

diff --git a/pkgs/by-name/bu/buzz-dev-mcp/package.nix b/pkgs/by-name/bu/buzz-dev-mcp/package.nix
new file mode 100644
index 000000000000..3fb332ebadf3
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-dev-mcp/package.nix
@@ -0,0 +1,71 @@
+{
+  buzz-cli,
+  lib,
+  runCommand,
+  rustPlatform,
+  bash,
+  gitMinimal,
+  makeBinaryWrapper,
+  ripgrep,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "buzz-dev-mcp";
+  # Shares the Buzz workspace source and Cargo lockfile with buzz-cli.
+  inherit (buzz-cli)
+    version
+    src
+    cargoHash
+    preBuild
+    postPatch
+    ;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeCheckInputs = [
+    bash
+    gitMinimal
+    ripgrep
+  ];
+
+  cargoBuildFlags = [ "--package=buzz-dev-mcp" ];
+  cargoTestFlags = [ "--package=buzz-dev-mcp" ];
+
+  # Some tests expand `~` against a writable HOME (block/buzz#8035).
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  postInstall = ''
+    # Fallbacks only: the user's own bash, git and ripgrep come first.
+    wrapProgram $out/bin/buzz-dev-mcp \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          bash
+          gitMinimal
+          ripgrep
+        ]
+      }
+  '';
+
+  passthru.tests.mcp-initialize =
+    runCommand "buzz-dev-mcp-mcp-initialize" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+      ''
+        export HOME=$TMPDIR
+        echo '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"test","version":"0"}}}' \
+          | buzz-dev-mcp > reply.json
+        grep -F '"serverInfo":{"name":"buzz-dev-mcp"' reply.json
+        touch $out
+      '';
+
+  meta = {
+    description = "Model Context Protocol (MCP) server for Buzz developers and AI coding agents";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    mainProgram = "buzz-dev-mcp";
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
