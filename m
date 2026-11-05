From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] mesh-llmPlugins.flash-moe: init at 0.1.1
Date: Thu, 05 Nov 2026 10:37:34 +0000
Message-ID: <583566.patch.7fb0a6a6764c@nixpkgs.nixlore.dev>
In-Reply-To: <583566@nixpkgs.nixlore.dev>
References: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566/commits/7fb0a6a6764c8db937bdb26b4334771b2b24efce
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm/plugins/default.nix  |  1 +
 .../me/mesh-llm/plugins/flash-moe/package.nix | 59 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/flash-moe/package.nix

diff --git a/pkgs/by-name/me/mesh-llm/plugins/default.nix b/pkgs/by-name/me/mesh-llm/plugins/default.nix
index 396beb6b7e13..1e530e08324c 100644
--- a/pkgs/by-name/me/mesh-llm/plugins/default.nix
+++ b/pkgs/by-name/me/mesh-llm/plugins/default.nix
@@ -5,6 +5,7 @@
 
 lib.makeScope newScope (self: {
   capsules = self.callPackage ./capsules/package.nix { };
+  flash-moe = self.callPackage ./flash-moe/package.nix { };
   metrics = self.callPackage ./metrics/package.nix { };
   openai-endpoint = self.callPackage ./openai-endpoint/package.nix { };
 })
diff --git a/pkgs/by-name/me/mesh-llm/plugins/flash-moe/package.nix b/pkgs/by-name/me/mesh-llm/plugins/flash-moe/package.nix
new file mode 100644
index 000000000000..926aea0627d3
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/flash-moe/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  buildPackages,
+  pkg-config,
+  openssl,
+  nix-update-script,
+  mesh-llm,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mesh-llm-flash-moe-plugin";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Mesh-LLM";
+    repo = "flash-moe-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yyYlN8EyNiuOcA/6KqgMDDnY2mg9UCVMwFsOKpAK0T0=";
+  };
+
+  cargoHash = "sha256-UnJEI+1sVUerGPDN87U9u9ssFylD4f3QRsdT44M01zI=";
+
+  __structuredAttrs = true;
+
+  # Otherwise mesh-llm-plugin's build script runs a prebuilt protoc.
+  env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
+
+  # reqwest's TLS uses OpenSSL except on macOS, which has its own.
+  nativeBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ];
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
+
+  passthru = {
+    # The name the plugin reports to the host, which must match its [[plugin]] entry.
+    pluginName = "flash-moe";
+    updateScript = nix-update-script { };
+    # Without a server URL or backend command the plugin refuses to start.
+    testSettings.url = "http://127.0.0.1:8000/v1";
+    tests.starts = mesh-llm.tests.plugins;
+  };
+
+  meta = {
+    description = "Flash-MoE inference endpoint plugin for MeshLLM";
+    longDescription = ''
+      Serves a Flash-MoE server's OpenAI-compatible endpoint to the mesh. Flash-MoE
+      itself isn't included; its inference engine uses Apple's Metal, so on Linux
+      the plugin can only attach to a server on another machine.
+    '';
+    homepage = "https://github.com/Mesh-LLM/flash-moe-plugin";
+    changelog = "https://github.com/Mesh-LLM/flash-moe-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "flash-moe";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
