From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] mesh-llmPlugins.openai-endpoint: init at 0.2.0
Date: Thu, 05 Nov 2026 10:37:29 +0000
Message-ID: <583566.patch.82183639244a@nixpkgs.nixlore.dev>
In-Reply-To: <583566@nixpkgs.nixlore.dev>
References: <583566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583566/commits/82183639244aa980166f904796d2e77a4130a8b5
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm/plugins/default.nix  |  8 +++
 .../plugins/openai-endpoint/package.nix       | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/default.nix
 create mode 100644 pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix

diff --git a/pkgs/by-name/me/mesh-llm/plugins/default.nix b/pkgs/by-name/me/mesh-llm/plugins/default.nix
new file mode 100644
index 000000000000..5f7db0f32779
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/default.nix
@@ -0,0 +1,8 @@
+{
+  lib,
+  newScope,
+}:
+
+lib.makeScope newScope (self: {
+  openai-endpoint = self.callPackage ./openai-endpoint/package.nix { };
+})
diff --git a/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix b/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix
new file mode 100644
index 000000000000..1c6109d3712b
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm/plugins/openai-endpoint/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  buildPackages,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mesh-llm-openai-endpoint-plugin";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Mesh-LLM";
+    repo = "openai-endpoint-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Dkxckn9l4JkAGATVRAHVZVB52icYXkRtQCvtncTh7QU=";
+  };
+
+  cargoHash = "sha256-BJ7g4i5L6wTyvKg+M+W60Br72+VFDK++YE3ITPa9q6U=";
+
+  __structuredAttrs = true;
+
+  # The mesh-llm-plugin this release pins runs a prebuilt protoc even when
+  # PROTOC is set (mesh-llm-plugin uses PROTOC since Mesh-LLM/mesh-llm#2448).
+  # Drop with the openai-endpoint release that has https://github.com/Mesh-LLM/openai-endpoint-plugin/pull/6.
+  postPatch = ''
+    substituteInPlace "$cargoDepsCopy"/*/mesh-llm-plugin-*/build.rs \
+      --replace-fail 'unsafe { std::env::set_var("PROTOC", protoc) };' \
+                     'if std::env::var_os("PROTOC").is_none() { unsafe { std::env::set_var("PROTOC", protoc) }; }'
+  '';
+
+  env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
+
+  # Only the tests' HTTP client (reqwest) needs OpenSSL; macOS uses its own TLS.
+  nativeCheckInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ];
+  checkInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
+
+  passthru = {
+    # The name the plugin reports to the host, which must match its [[plugin]] entry.
+    pluginName = "openai-endpoint";
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Attach an OpenAI-compatible server to a MeshLLM mesh";
+    homepage = "https://github.com/Mesh-LLM/openai-endpoint-plugin";
+    changelog = "https://github.com/Mesh-LLM/openai-endpoint-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "openai-endpoint";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..413cb3883acb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7265,6 +7265,8 @@ with pkgs;
       inherit modules;
     };
 
+  mesh-llmPlugins = recurseIntoAttrs (callPackage ../by-name/me/mesh-llm/plugins { });
+
   nushellPlugins = recurseIntoAttrs (callPackage ../by-name/nu/nushell/plugins { });
 
   net-tools =
