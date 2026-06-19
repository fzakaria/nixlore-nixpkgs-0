From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: init at 1.8.0
Date: Fri, 19 Jun 2026 16:05:38 +0000
Message-ID: <533338.patch.309790541c85@nixpkgs.nixlore.dev>
In-Reply-To: <533338@nixpkgs.nixlore.dev>
References: <533338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533338/commits/309790541c852ccb704b6d76fa037e3f97c207f3
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/da/datadog-pup/package.nix

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
new file mode 100644
index 000000000000..a4c1ec9955b4
--- /dev/null
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  cacert,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "datadog-pup";
+  version = "1.8.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "DataDog";
+    repo = "pup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8leLUaoce3i4i2asd0tzhbM4mXAOkn/rdNIaGLLCfko=";
+  };
+
+  cargoHash = "sha256-+F5P2tOLGSjABD4B0MG84x1uVI4o06Kl1nZfOS7tP1Y=";
+
+  checkType = "debug";
+  dontUseCargoParallelTests = true;
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # This test is missing a case for aarch64-linux
+    "--skip=extensions::install::tests::test_find_platform_asset_found"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  preCheck = ''
+    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for Datadog's observability platform";
+    homepage = "https://github.com/DataDog/pup";
+    changelog = "https://github.com/DataDog/pup/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "pup";
+    maintainers = with lib.maintainers; [ deejayem ];
+    platforms = lib.platforms.unix;
+  };
+})
