From: "Chuck Boecking" <chuck@chuboe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] http-nu: init at 0.5.0
Date: Wed, 05 Nov 2025 21:26:25 +0000
Message-ID: <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
In-Reply-To: <458947@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947/commits/182ca73786c0ae0e5e747d55c2fc100d78a74ba8
X-GitHub-Login: cboecking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/http-nu/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ht/http-nu/package.nix

diff --git a/pkgs/by-name/ht/http-nu/package.nix b/pkgs/by-name/ht/http-nu/package.nix
new file mode 100644
index 000000000000..812941d8f9e9
--- /dev/null
+++ b/pkgs/by-name/ht/http-nu/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenvNoCC,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "http-nu";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "cablehead";
+    repo = "http-nu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ri0/HnTINXGrdzh26uT+JD32sbKLnbzq8ps2+LUbbI8=";
+  };
+
+  cargoHash = "sha256-C4VYE6dLHwYaJ9LI4A+R1AvK3Qu8lV2ISy+8ymFKQg8=";
+
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    rustPlatform.bindgenHook
+  ];
+
+  # Most tests require sandbox-incompatible operations:
+  # - Integration tests (server_test, server_missing_host) require network and curl binary
+  # - test_handler requires temporary filesystem writes
+  # - Only test_engine could run in sandbox, but selective enablement adds maintenance burden
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Serve a Nushell closure over HTTP";
+    longDescription = ''
+      http-nu is a tool that allows you to serve Nushell closures over HTTP,
+      making it easy to create web services using Nushell's powerful scripting
+      capabilities.
+    '';
+    homepage = "https://github.com/cablehead/http-nu";
+    changelog = "https://github.com/cablehead/http-nu/blob/v${finalAttrs.version}/changes/v${finalAttrs.version}.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      cablehead
+      cboecking
+    ];
+    mainProgram = "http-nu";
+  };
+})
