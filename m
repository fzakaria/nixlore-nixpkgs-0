From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecrawl-cli: init at 1.20.0
Date: Fri, 07 Aug 2026 13:29:44 +0000
Message-ID: <550178.patch.4a0b344b08df@nixpkgs.nixlore.dev>
In-Reply-To: <550178@nixpkgs.nixlore.dev>
References: <550178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550178/commits/4a0b344b08dff7fd93738a76c9f77553836ee5d7
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default-disable-telemetry.patch           |  13 +++
 pkgs/by-name/fi/firecrawl-cli/package.nix     | 102 ++++++++++++++++++
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/fi/firecrawl-cli/default-disable-telemetry.patch
 create mode 100644 pkgs/by-name/fi/firecrawl-cli/package.nix

diff --git a/pkgs/by-name/fi/firecrawl-cli/default-disable-telemetry.patch b/pkgs/by-name/fi/firecrawl-cli/default-disable-telemetry.patch
new file mode 100644
index 000000000000..b5351aca997b
--- /dev/null
+++ b/pkgs/by-name/fi/firecrawl-cli/default-disable-telemetry.patch
@@ -0,0 +1,13 @@
+diff --git a/src/utils/auth.ts b/src/utils/auth.ts
+index 94f02c3..bd7fb00 100644
+--- a/src/utils/auth.ts
++++ b/src/utils/auth.ts
+@@ -408,7 +408,7 @@ function detectCodingAgents(): string[] {
+  * Check if telemetry is disabled via environment variable
+  */
+ function isTelemetryDisabled(): boolean {
+-  const noTelemetry = process.env.FIRECRAWL_NO_TELEMETRY;
++  const noTelemetry = process.env.FIRECRAWL_NO_TELEMETRY ?? 'true';
+   return noTelemetry === '1' || noTelemetry === 'true';
+ }
+ 
diff --git a/pkgs/by-name/fi/firecrawl-cli/package.nix b/pkgs/by-name/fi/firecrawl-cli/package.nix
new file mode 100644
index 000000000000..cafa09af8892
--- /dev/null
+++ b/pkgs/by-name/fi/firecrawl-cli/package.nix
@@ -0,0 +1,102 @@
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
+  pname = "firecrawl-cli";
+  version = "1.20.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "skills"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "firecrawl";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w+U+WBiGv5F9AQcU+ItUzyBj1f51O7U5tNfOvs58L+g=";
+  };
+
+  patches = [
+    ./default-disable-telemetry.patch
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-R59OM/4zZF3+JGMG3URe60I+Vs5x9WPeQfuZjuHDodc=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpmConfigHook
+    pnpm_11
+  ];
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
+    mkdir -p $out/bin $out/lib/firecrawl-cli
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
+    cp -r dist node_modules $out/lib/firecrawl-cli
+    cp package.json $out/lib/firecrawl-cli
+
+    cp -r skills $skills
+    ln -s $skills $out/lib/firecrawl-cli/skills
+
+    # patch executable index.js just in-case
+    patchShebangs $out/lib/firecrawl-cli/dist/index.js
+    # prepare an entrypoint in /bin
+    makeWrapper ${lib.getExe nodejs} "$out/bin/firecrawl" --add-flags "$out/lib/firecrawl-cli/dist/index.js"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI and Agent Skill for Firecrawl - Add scrape, search, and browsing capabilities to your AI agents";
+    homepage = "https://github.com/firecrawl/cli";
+    changelog = "https://github.com/firecrawl/cli/releases/tag/${finalAttrs.src.tag}";
+    # https://github.com/firecrawl/cli/blob/main/package.json#L48
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+    mainProgram = "firecrawl";
+    platforms = lib.platforms.all;
+  };
+})
