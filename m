From: "Mix" <32300164+mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bendsql: init at 0.34.2
Date: Thu, 02 Jul 2026 10:34:33 +0000
Message-ID: <537762.patch.4e45f75b8e30@nixpkgs.nixlore.dev>
In-Reply-To: <537762@nixpkgs.nixlore.dev>
References: <537762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537762/commits/4e45f75b8e30b4b177976b5be5b9ddb3e874dea7
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5.5)
---
 pkgs/by-name/be/bendsql/package.nix | 60 +++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/be/bendsql/package.nix

diff --git a/pkgs/by-name/be/bendsql/package.nix b/pkgs/by-name/be/bendsql/package.nix
new file mode 100644
index 000000000000..47afd7653c68
--- /dev/null
+++ b/pkgs/by-name/be/bendsql/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  sqlite,
+  versionCheckHook,
+  nix-update-script,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "bendsql";
+  version = "0.34.2";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-TSHUts54DfgWMTHuCUzjRdDVx6QXpOm+5Lhli6rlnqQ=";
+  };
+
+  cargoHash = "sha256-ST2ybXxXMd5MRFaITEoFRw0/yx+dOkff6vVm3mW87A4=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
+  env = {
+    BENDSQL_BUILD_INFO = "nixpkgs";
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
+  };
+
+  postPatch = ''
+    substituteInPlace build.rs \
+      --replace-fail "BuildBuilder::default().build_timestamp(true).build()?" \
+                     "BuildBuilder::default().build_timestamp(false).build()?"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "bendsql --version";
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Native command-line client for Databend";
+    mainProgram = "bendsql";
+    homepage = "https://github.com/databendlabs/bendsql";
+    changelog = "https://github.com/databendlabs/bendsql/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mnixry ];
+  };
+})
