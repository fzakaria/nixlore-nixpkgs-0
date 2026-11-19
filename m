From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qlue-ls: init at 3.13.1
Date: Thu, 19 Nov 2026 10:23:54 +0000
Message-ID: <590325.patch.ff606f4c095c@nixpkgs.nixlore.dev>
In-Reply-To: <590325@nixpkgs.nixlore.dev>
References: <590325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590325/commits/ff606f4c095c2e13bd25b022a702a0fd7860a9e2
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ql/qlue-ls/package.nix | 56 +++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ql/qlue-ls/package.nix

diff --git a/pkgs/by-name/ql/qlue-ls/package.nix b/pkgs/by-name/ql/qlue-ls/package.nix
new file mode 100644
index 000000000000..efc3cdb20017
--- /dev/null
+++ b/pkgs/by-name/ql/qlue-ls/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  cacert,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "qlue-ls";
+  version = "3.13.1";
+
+  src = fetchFromGitHub {
+    owner = "qlever-dev";
+    repo = "qlue-ls";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-th72T0Xu+IXJaz3q4W4ROR7IqQHcNWfb+rUvXbxKTeA=";
+  };
+
+  cargoHash = "sha256-MPxdX4Bb+Oo+YBhKFjB+58ZEYC4/olx6+Dgs4rZxPN0=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/qlever-dev/qlue-ls/releases/tag/v${finalAttrs.version}";
+    description = "Language server for SPARQL";
+    homepage = "https://github.com/qlever-dev/qlue-ls";
+    license = lib.licenses.mit;
+    mainProgram = "qlue-ls";
+    teams = with lib.teams; [ ngi ];
+  };
+})
