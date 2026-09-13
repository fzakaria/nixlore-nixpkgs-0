From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cortex-tools: drop
Date: Sun, 13 Sep 2026 13:15:09 +0000
Message-ID: <562885.patch.12d459b8a58b@nixpkgs.nixlore.dev>
In-Reply-To: <562885@nixpkgs.nixlore.dev>
References: <562885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562885/commits/12d459b8a58b2dbafe6b3300aef4d6bad56e658b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cortex-tools/package.nix | 79 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 79 deletions(-)
 delete mode 100644 pkgs/by-name/co/cortex-tools/package.nix

diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
deleted file mode 100644
index 84ae824e5c51..000000000000
--- a/pkgs/by-name/co/cortex-tools/package.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  gitUpdater,
-  versionCheckHook,
-  installShellFiles,
-  stdenv,
-  nix-update-script,
-}:
-buildGoModule (finalAttrs: {
-  pname = "cortex-tools";
-  version = "0.11.3";
-
-  src = fetchFromGitHub {
-    owner = "grafana-cold-storage";
-    repo = "cortex-tools";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-+GWUC+lnCn5Nw2WytSvW/UsIMmMelCCsnKdBCHuue24=";
-  };
-
-  vendorHash = null;
-
-  subPackages = [
-    "cmd/benchtool"
-    "cmd/cortextool"
-    "cmd/e2ealerting"
-    "cmd/logtool"
-  ];
-
-  env.CGO_ENABLED = 0;
-
-  ldflags = [
-    "-X github.com/grafana-cold-storage/cortex-tools/pkg/version.Version=${finalAttrs.src.tag}"
-    "-s"
-    "-w"
-  ];
-
-  doCheck = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd cortextool \
-      --bash <($out/bin/cortextool --completion-script-bash) \
-      --zsh <($out/bin/cortextool --completion-script-zsh)
-
-    $out/bin/cortextool --help-man > cortextool.1
-    installManPage cortextool.1
-  '';
-
-  doInstallCheck = true;
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  versionCheckProgramArg = "version";
-
-  meta = {
-    changelog = "https://github.com/grafana-cold-storage/cortex-tools/releases/tag/${finalAttrs.src.tag}";
-    description = "Tools used for interacting with Cortex, a Prometheus-compatible server";
-    longDescription = ''
-      Tools used for interacting with Cortex, a horizontally scalable, highly available, multi-tenant, long term Prometheus server:
-
-      - benchtool: A powerful YAML driven tool for benchmarking Cortex write and query API.
-      - cortextool: Interacts with user-facing Cortex APIs and backend storage components.
-      - logtool: Tool which parses Cortex query-frontend logs and formats them for easy analysis.
-      - e2ealerting: Tool that helps measure how long an alert takes from scrape of sample to Alertmanager notification delivery.
-    '';
-    homepage = "https://github.com/grafana-cold-storage/cortex-tools";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux ++ lib.platforms.windows ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ videl ];
-    mainProgram = "cortextool";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 97c00cce4d15..63825d008751 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -613,6 +613,7 @@ mapAliases {
   corepack_20 = nodejs_20;
   corepack_latest = throw "'corepack_latest' has been removed, use 'corepack.override { nodejs-slim = pkgs.nodejs-slim_latest; }' instead"; # Added 2025-10-25
   coreth = throw "'coreth' has been moved to 'avalanchego' by upstream"; # Added 2026-01-15
+  cortex-tools = throw "'cortex-tools' has been removed because the upstream repository is archived and no longer maintained. If you are using it with Grafana Mimir, use 'mimirtool' instead."; # Added 2026-09-13
   cosmic-applibrary = warnAlias "'cosmic-applibrary' has been renamed to 'cosmic-app-library'" cosmic-app-library; # Added 2026-07-01
   cosmic-tasks = throw "'cosmic-tasks' has been renamed to/replaced by 'tasks'"; # Converted to throw 2025-10-27
   cotton = throw "'cotton' has been removed since it is vulnerable to CVE-2025-62518 and upstream is unmaintained"; # Added 2025-10-26
