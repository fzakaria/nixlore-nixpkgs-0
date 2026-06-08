From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecrawl-mcp: init at 3.24.0
Date: Mon, 08 Jun 2026 08:58:19 +0000
Message-ID: <529443.patch.336b5b489ab4@nixpkgs.nixlore.dev>
In-Reply-To: <529443@nixpkgs.nixlore.dev>
References: <529443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529443/commits/336b5b489ab41d5cea534a77d8e0429e5320ce20
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firecrawl-mcp/package.nix | 105 ++++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/fi/firecrawl-mcp/package.nix

diff --git a/pkgs/by-name/fi/firecrawl-mcp/package.nix b/pkgs/by-name/fi/firecrawl-mcp/package.nix
new file mode 100644
index 000000000000..7724d45596c1
--- /dev/null
+++ b/pkgs/by-name/fi/firecrawl-mcp/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenvNoCC,
+
+  fetchFromGitHub,
+  fetchPnpmDeps,
+
+  makeWrapper,
+  nodejs,
+  pnpm_11,
+  pnpmConfigHook,
+
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "firecrawl-mcp";
+  version = "3.24.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "firecrawl";
+    repo = "firecrawl-mcp-server";
+    # currently no tags for latest releases
+    # https://github.com/firecrawl/firecrawl-mcp-server/issues/255
+    rev = "2ca018dcf85356f5299959eebd184baabb1f40c0";
+    hash = "sha256-uLJ+tWrCd7BkBDf8JsSybMLqrVYaw/boyMySv123cCY=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpmConfigHook
+    pnpm_11
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-LcLWmGRQN7Y0jzr1JECdOmNP3hLZG1i5/hRMvq+ae1M=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/firecrawl-mcp
+
+    # `pnpm build` doesn't bundle dependencies so we'll need to keep node_modules
+    # - remove unnecessary files
+    CI=true pnpm --ignore-scripts --prod prune
+    find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+    # - remove non-deterministic files
+    rm node_modules/{.modules.yaml,.pnpm-workspace-state-v1.json}
+    # - copy over node modules
+    cp -r dist node_modules $out/lib/firecrawl-mcp
+    cp package.json $out/lib/firecrawl-mcp
+
+    # patch executable index.js just in-case
+    patchShebangs $out/lib/firecrawl-mcp/dist/index.js
+    # prepare an entrypoint in /bin
+    makeWrapper ${lib.getExe nodejs} "$out/bin/firecrawl-mcp" --add-flags "$out/lib/firecrawl-mcp/dist/index.js"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://docs.firecrawl.dev/mcp-server";
+    changelog = "https://github.com/firecrawl/firecrawl-mcp-server/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    description = "A Model Context Protocol (MCP) server that brings Firecrawl to MCP-compatible AI agents";
+    longDescription = ''
+      A Model Context Protocol (MCP) server implementation that integrates
+      Firecrawl for searching, scraping, and interacting with the web.
+      You can either use the remote hosted Firecrawl or a self-hosted instance.
+
+      Features:
+      * Search the web and get full page content
+      * Scrape any URL into clean, structured data
+      * Interact with pages — click, navigate, and operate
+      * Deep research with autonomous agent
+      * Browser session management
+      * Cloud and self-hosted support
+      * Streamable HTTP support
+    '';
+    license = lib.licenses.mit;
+    mainProgram = "firecrawl-mcp";
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+    platforms = lib.platforms.all;
+  };
+})
