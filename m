From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] mesh-llmPlugins.metrics: init at 0.1.1
Date: Thu, 05 Nov 2026 10:37:33 +0000
Message-ID: <583566.patch.716d411e15d6@nixpkgs.nixlore.dev>
In-Reply-To: <583566@nixpkgs.nixlore.dev>
References: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566/commits/716d411e15d6abaee2da80054eee9ed3c069148a
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm/plugins/default.nix  |  1 +
 .../me/mesh-llm/plugins/metrics/package.nix   | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/metrics/package.nix

diff --git a/pkgs/by-name/me/mesh-llm/plugins/default.nix b/pkgs/by-name/me/mesh-llm/plugins/default.nix
index df54eaeefee3..396beb6b7e13 100644
--- a/pkgs/by-name/me/mesh-llm/plugins/default.nix
+++ b/pkgs/by-name/me/mesh-llm/plugins/default.nix
@@ -5,5 +5,6 @@
 
 lib.makeScope newScope (self: {
   capsules = self.callPackage ./capsules/package.nix { };
+  metrics = self.callPackage ./metrics/package.nix { };
   openai-endpoint = self.callPackage ./openai-endpoint/package.nix { };
 })
diff --git a/pkgs/by-name/me/mesh-llm/plugins/metrics/package.nix b/pkgs/by-name/me/mesh-llm/plugins/metrics/package.nix
new file mode 100644
index 000000000000..023013c57ed2
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/metrics/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  buildPackages,
+  nix-update-script,
+  mesh-llm,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mesh-llm-metrics-plugin";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Mesh-LLM";
+    repo = "metrics-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G23FKj5LVFUg0Om9v7aPLHsSbZ2js+vz6bekIPICnwY=";
+  };
+
+  cargoHash = "sha256-TAn0G4k/Wfi/t9hnWXjIKcpzVLHC3lnpL9IqabBa3n0=";
+
+  __structuredAttrs = true;
+
+  # Otherwise mesh-llm-plugin's build script runs a prebuilt protoc.
+  env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
+
+  passthru = {
+    # The name the plugin reports to the host, which must match its [[plugin]] entry.
+    pluginName = "metrics";
+    updateScript = nix-update-script { };
+    tests.starts = mesh-llm.tests.plugins;
+  };
+
+  meta = {
+    description = "Metrics capability plugin for MeshLLM";
+    homepage = "https://github.com/Mesh-LLM/metrics-plugin";
+    changelog = "https://github.com/Mesh-LLM/metrics-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "metrics";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
