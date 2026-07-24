From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/text-embeddings-inference: add module
Date: Fri, 24 Jul 2026 20:25:35 +0000
Message-ID: <545378.patch.542f44a43cf9@nixpkgs.nixlore.dev>
In-Reply-To: <545378@nixpkgs.nixlore.dev>
References: <545378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545378/commits/542f44a43cf926c2e48a71d648a6e79a0391495d
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `services.text-embeddings-inference` NixOS module running the
`text-embeddings-router` server as a hardened, dynamically-user systemd
service, with a NixOS test that serves a small embedding model and verifies
the `/embed` endpoint.

Assisted-by: Z.Ai/GLM
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../misc/text-embeddings-inference.nix        | 154 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/text-embeddings-inference.nix     |  39 +++++
 .../te/text-embeddings-inference/package.nix  |   6 +-
 6 files changed, 202 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/misc/text-embeddings-inference.nix
 create mode 100644 nixos/tests/text-embeddings-inference.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0f0c252654b1..a37c19c5884a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -22,6 +22,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [text-embeddings-inference](#opt-services.text-embeddings-inference.enable), a high-performance inference server for text embedding, reranking, and sequence-classification models.
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index de6172266d5e..6aa95d58637d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1000,6 +1000,7 @@
   ./services/misc/tautulli.nix
   ./services/misc/tdarr
   ./services/misc/tee-supplicant
+  ./services/misc/text-embeddings-inference.nix
   ./services/misc/tiddlywiki.nix
   ./services/misc/tp-auto-kbbl.nix
   ./services/misc/transfer-sh.nix
diff --git a/nixos/modules/services/misc/text-embeddings-inference.nix b/nixos/modules/services/misc/text-embeddings-inference.nix
new file mode 100644
index 000000000000..6c17d05ef6d0
--- /dev/null
+++ b/nixos/modules/services/misc/text-embeddings-inference.nix
@@ -0,0 +1,154 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.text-embeddings-inference;
+  inherit (lib)
+    escapeShellArgs
+    getExe
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    optional
+    types
+    ;
+in
+{
+  options.services.text-embeddings-inference = {
+    enable = mkEnableOption "Hugging Face Text Embeddings Inference server";
+
+    package = mkPackageOption pkgs "text-embeddings-inference" { };
+
+    modelId = mkOption {
+      type = types.str;
+      example = "BAAI/bge-base-en-v1.5";
+      description = ''
+        Hugging Face model id, or local path to a model directory, to serve. See
+        <https://huggingface.co/models?other=text-embeddings-inference> for
+        compatible models.
+      '';
+    };
+
+    hostname = mkOption {
+      type = types.str;
+      default = "0.0.0.0";
+      description = "Address to listen on.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8080;
+      description = "Port to listen on.";
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "/run/secrets/text-embeddings-inference.env";
+      description = ''
+        Path to an environment file loaded by the service. Use it to provide
+        `HF_TOKEN` for gated/private models, e.g.:
+
+        ```
+        HF_TOKEN=hf_xxx
+        ```
+
+        An environment file is used instead of {manpage}`systemd.exec(5)`
+        `LoadCredential=` because the server reads `HF_TOKEN` directly from the
+        process environment.
+      '';
+    };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        Extra command-line arguments passed to `text-embeddings-router`
+        (for example `--pooling`, `--dtype`, `--max-batch-tokens`). See
+        `text-embeddings-router --help`.
+      '';
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for the configured port.
+
+        The server has no built-in authentication, so only enable this when
+        access is otherwise restricted (e.g. bound to `127.0.0.1`, or placed
+        behind an authenticating reverse proxy).
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.text-embeddings-inference = {
+      description = "Hugging Face Text Embeddings Inference server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      environment.HF_HOME = "/var/lib/text-embeddings-inference";
+
+      serviceConfig = {
+        Type = "exec";
+        DynamicUser = true;
+        ExecStart = escapeShellArgs (
+          [
+            (getExe cfg.package)
+            "--model-id"
+            cfg.modelId
+            "--hostname"
+            cfg.hostname
+            "--port"
+            (toString cfg.port)
+          ]
+          ++ cfg.extraArgs
+        );
+        EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
+        StateDirectory = "text-embeddings-inference";
+        WorkingDirectory = "/var/lib/text-embeddings-inference";
+
+        CapabilityBoundingSet = [ "" ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [ "@system-service" ];
+        UMask = "0077";
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.gdifolco ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1bda1b0f5236..5a3ac9833203 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1748,6 +1748,7 @@ in
   temporal = runTest ./temporal.nix;
   terminal-emulators = handleTest ./terminal-emulators.nix { };
   test-containers-bittorrent = runTest ./test-containers-bittorrent.nix;
+  text-embeddings-inference = runTest ./text-embeddings-inference.nix;
   thanos = runTest ./thanos.nix;
   thelounge = handleTest ./thelounge.nix { };
   tiddlywiki = runTest ./tiddlywiki.nix;
diff --git a/nixos/tests/text-embeddings-inference.nix b/nixos/tests/text-embeddings-inference.nix
new file mode 100644
index 000000000000..aed00f1654fb
--- /dev/null
+++ b/nixos/tests/text-embeddings-inference.nix
@@ -0,0 +1,39 @@
+{ lib, ... }:
+{
+  name = "text-embeddings-inference";
+  meta.maintainers = with lib.maintainers; [ gdifolco ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.text-embeddings-inference = {
+        enable = true;
+        # Small, publicly downloadable model (~90 MB) so cold start and warmup
+        # stay fast. all-MiniLM-L6-v2 emits 384-dimensional embeddings.
+        modelId = "sentence-transformers/all-MiniLM-L6-v2";
+        openFirewall = true;
+      };
+    };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("text-embeddings-inference.service")
+    machine.wait_for_open_port(8080)
+
+    # `/embed` returns a bare JSON array of embedding vectors (one per input).
+    response = machine.succeed(
+      """
+      curl -fsS -X POST http://127.0.0.1:8080/embed \
+        -H 'Content-Type: application/json' \
+        -d '{"inputs":"hello world"}'
+      """
+    )
+
+    embeddings = json.loads(response)
+    assert isinstance(embeddings, list) and len(embeddings) == 1, (
+      "unexpected /embed response: " + response[:200]
+    )
+    assert len(embeddings[0]) == 384, "expected a 384-dimensional vector"
+  '';
+}
diff --git a/pkgs/by-name/te/text-embeddings-inference/package.nix b/pkgs/by-name/te/text-embeddings-inference/package.nix
index 9774db70c183..3fa343499ac9 100644
--- a/pkgs/by-name/te/text-embeddings-inference/package.nix
+++ b/pkgs/by-name/te/text-embeddings-inference/package.nix
@@ -8,6 +8,7 @@
   openssl,
   versionCheckHook,
   nix-update-script,
+  nixosTests,
   testers,
 }:
 
@@ -65,7 +66,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    tests = {
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+      text-embeddings-inference = nixosTests.text-embeddings-inference;
+    };
   };
 
   meta = {
