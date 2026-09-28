From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollaya: init at 0.7.5
Date: Mon, 28 Sep 2026 14:52:51 +0000
Message-ID: <567898.patch.824ebcb3e747@nixpkgs.nixlore.dev>
In-Reply-To: <567898@nixpkgs.nixlore.dev>
References: <567898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567898/commits/824ebcb3e747530ed007a2fb0e9c82ffc1b93946
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollaya/package.nix | 61 ++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ol/ollaya/package.nix

diff --git a/pkgs/by-name/ol/ollaya/package.nix b/pkgs/by-name/ol/ollaya/package.nix
new file mode 100644
index 000000000000..15afe5bc07c6
--- /dev/null
+++ b/pkgs/by-name/ol/ollaya/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cacert,
+  onnxruntime,
+  llama-cpp,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ollaya";
+  version = "0.7.5";
+
+  src = fetchFromGitHub {
+    owner = "ollaya-dev";
+    repo = "ollaya";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T4uY31ONSPsHdTtE6u89UCKDGIVX/cdyWTt+kEB0/cM=";
+  };
+
+  cargoHash = "sha256-IFFDMauewq3JOerPOEZy9a/HCBvYT+VbKOLXl+TPqfU=";
+
+  buildInputs = [ onnxruntime ];
+
+  __structuredAttrs = true;
+
+  env = {
+    ORT_STRATEGY = "system";
+    ORT_LIB_LOCATION = "${lib.getLib onnxruntime}/lib";
+    ORT_PREFER_DYNAMIC_LINK = "true";
+  };
+
+  # The client tests hit local mock servers, but reqwest refuses to build a client without a trust store.
+  nativeCheckInputs = [ cacert ];
+
+  # GGUF runners dlopen llama.cpp from here and refuse any version but the one pinned in
+  # scripts/llama-cpp.sh, so llama-cpp must match it.
+  postInstall = ''
+    # ort's copy-dylibs duplicates onnxruntime next to the binary.
+    rm $out/lib/libonnxruntime*
+    mkdir -p $out/lib/ollaya
+    ln -s ${lib.getLib llama-cpp}/lib $out/lib/ollaya/llama
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Run open decision models locally behind a TypeSafe-compatible API";
+    homepage = "https://ollaya.dev";
+    changelog = "https://github.com/ollaya-dev/ollaya/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ happysalada ];
+    mainProgram = "ollaya";
+    platforms = lib.platforms.linux;
+  };
+})
