From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsecretspec-resolver: init at 0.21.0
Date: Thu, 24 Sep 2026 04:43:59 +0000
Message-ID: <566390.patch.022d6b7afd66@nixpkgs.nixlore.dev>
In-Reply-To: <566390@nixpkgs.nixlore.dev>
References: <566390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566390/commits/022d6b7afd662e908a829bd3596b392b64aa91a8
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the C11 IPC client separately from the embedded Rust-backed ABI. Use yyjson, run upstream C tests, and validate the 1.0.0 pkg-config ABI version.

https://github.com/cachix/secretspec/releases/tag/v0.21.0

Assisted-by: OpenAI Codex CLI 0.155.1 (gpt-6-sol)
Assisted-by: OpenAI Codex (GPT-6)
---
 .../li/libsecretspec-resolver/package.nix     | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/li/libsecretspec-resolver/package.nix

diff --git a/pkgs/by-name/li/libsecretspec-resolver/package.nix b/pkgs/by-name/li/libsecretspec-resolver/package.nix
new file mode 100644
index 000000000000..58096b372347
--- /dev/null
+++ b/pkgs/by-name/li/libsecretspec-resolver/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  yyjson,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libsecretspec-resolver";
+  version = "0.21.0";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cachix";
+    repo = "secretspec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-12jIhLZhtyQwkt2vKHqjGOuKSwwevcxzp8Ii02RTMLY=";
+  };
+
+  cmakeDir = "../libsecretspec-resolver";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [ yyjson ];
+
+  doCheck = true;
+
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      version = "1.0.0";
+      versionCheck = true;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "C client for SecretSpec's local resolver protocol";
+    homepage = "https://secretspec.dev";
+    changelog = "https://github.com/cachix/secretspec/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      domenkozar
+      sandydoo
+    ];
+    pkgConfigModules = [ "secretspec-resolver" ];
+  };
+})
