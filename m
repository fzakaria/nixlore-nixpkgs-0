From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mesh-llm-ffi: init at 0.80.0
Date: Wed, 04 Nov 2026 01:02:29 +0000
Message-ID: <582939.patch.71b0e6be1163@nixpkgs.nixlore.dev>
In-Reply-To: <582939@nixpkgs.nixlore.dev>
References: <582939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582939/commits/71b0e6be11638d2366059f13101db03b243435c3
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-2.5-pro)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm-ffi/package.nix | 63 ++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/me/mesh-llm-ffi/package.nix

diff --git a/pkgs/by-name/me/mesh-llm-ffi/package.nix b/pkgs/by-name/me/mesh-llm-ffi/package.nix
new file mode 100644
index 000000000000..68cdb8e1bb68
--- /dev/null
+++ b/pkgs/by-name/me/mesh-llm-ffi/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  aws-lc,
+  pkg-config,
+  sqlite,
+  mesh-llm,
+  skippy-native-runtime,
+}:
+
+# nixpkgs-update: no auto update
+# mesh-llm's update script updates the release.
+rustPlatform.buildRustPackage {
+  pname = "mesh-llm-ffi";
+
+  __structuredAttrs = true;
+
+  inherit (skippy-native-runtime) version;
+  src = skippy-native-runtime.meshLlmSrc;
+  inherit (mesh-llm) cargoDeps postPatch env;
+
+  cargoBuildFlags = [
+    "--package"
+    "mesh-llm-ffi"
+  ];
+  # As upstream's mesh/scripts/package-native-sdk.sh; the feature is still empty in 0.80.0.
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "embedded-runtime" ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  # Found through pkg-config by aws-lc-sys and rusqlite's libsqlite3-sys.
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
+
+  # mesh-llm runs the workspace's tests, this crate's included.
+  doCheck = false;
+
+  # Only the shared library the SDKs load; cargo's install would also ship the
+  # static library and rlib the crate builds.
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 target/*/release/libmeshllm_ffi${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libmeshllm_ffi${stdenv.hostPlatform.extensions.sharedLibrary}
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Native FFI bridge for MeshLLM language bindings";
+    homepage = "https://github.com/Mesh-LLM/mesh-llm";
+    inherit (skippy-native-runtime.meta) changelog;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kleinbem ];
+    inherit (skippy-native-runtime.meta) platforms;
+  };
+}
